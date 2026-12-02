<?php
session_start();

if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    
    <link rel="stylesheet" href="css/bootstrap.css">
    <link href="https://fonts.googleapis.com/css?family=Poppins:600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/biometria.css">
    <title>Reconocimiento Facial</title>
    <script defer src="js/face-api.js"></script>
</head>
<body>

<div class="carta-verificacion">
    <h2 class="titulo-principal">Validación de Identidad</h2>
    <div id="estado_modelos" class="estado-cargando">Iniciando cámara y modelos de reconocimiento.</div>
    <p class="text-muted texto-sub">El sistema buscará tu vector en la base de datos.</p>

    <div class="contenedor-camara">
        <video id="video_camara" autoplay muted playsinline></video>
    </div>

    <button type="button" id="btn_capturar" class="btn-verificar" onclick="tomarCaptura()" disabled>
        CARGANDO IMÁGENES DE ROSTROS...
    </button>

    <a href="login.php" class="btn btn-outline-dark btn-block btn-regresar mt-3">
        VOLVER AL INICIO DE SESIÓN
    </a>

    <div id="resultados" class="mt-3"></div>
</div>

<script>
    let video;
    let btnCapturar;
    let estadoModelos;
    let idSeguimiento;
    let lienzoIA;
    let comparadorRostros = null; 
    const TOLERANCIA = 0.45; 
    function actualizarEstado(mensaje, color = 'black') {
        if (!estadoModelos) {
            estadoModelos = document.getElementById('estado_modelos');
        }
        if (estadoModelos) {
            estadoModelos.innerHTML = mensaje;
            estadoModelos.style.color = color;
        }
    }
    function calcularPorcentajeSimilitud(distancia, umbral = TOLERANCIA) {
        if (distancia >= umbral) {
            let porcentajeRechazo = Math.max(0, (1 - (distancia / 1.0)) * 100);
            return porcentajeRechazo.toFixed(1);
        }
        let similitud = (1 - (distancia / (umbral * 2))) * 100;
        return Math.min(100, similitud).toFixed(1);
    }
    async function iniciarCamara() {
        try {
            if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
                actualizarEstado("Tu navegador o conexión (se requiere HTTPS o localhost) no soporta el acceso a la cámara.", "red");
                return;
            }

            const flujo = await navigator.mediaDevices.getUserMedia({
                video: { width: { ideal: 640 }, height: { ideal: 480 }, facingMode: "user" }
            });
            video.srcObject = flujo;
        } catch (err) {
            actualizarEstado("No se pudo acceder a la cámara. Revisa los permisos del navegador.", "red");
            console.error("Error al acceder a la cámara:", err);
        }
    }

    window.addEventListener('DOMContentLoaded', async () => {
        video = document.getElementById('video_camara');
        btnCapturar = document.getElementById('btn_capturar');
        estadoModelos = document.getElementById('estado_modelos');

        await iniciarCamara();
        
        try {
            const URL_MODELOS = 'modelos_reconocimiento/';
            
            await faceapi.nets.ssdMobilenetv1.loadFromUri(URL_MODELOS);
            await faceapi.nets.tinyFaceDetector.loadFromUri(URL_MODELOS); 
            await faceapi.nets.faceLandmark68Net.loadFromUri(URL_MODELOS);
            await faceapi.nets.faceRecognitionNet.loadFromUri(URL_MODELOS);
            
            actualizarEstado("Los modelos están listos. Verificando imágenes de rostros...", "black");
            
            const respuesta = await fetch('obtener_vector.php');
            const listaUsuarios = await respuesta.json();
            
            comparadorRostros = await cargarRostrosReferencia(listaUsuarios);
            
            if (comparadorRostros) {
                actualizarEstado("Escaneando tu rostro...", "green");
                btnCapturar.disabled = false;
                btnCapturar.innerText = "VERIFICAR Y ACCEDER";
                
                video.addEventListener('play', iniciarSeguimientoFacial);
                if (!video.paused) iniciarSeguimientoFacial();
            } else {
                actualizarEstado("Error: No hay vectores o datos biométricos válidos registrados.", "red");
            }
        } catch (error) {
            actualizarEstado("Error al iniciar el sistema de reconocimiento facial.", "red");
            console.error("Error en inicialización:", error);
        }
    });

    async function cargarRostrosReferencia(listaUsuarios) {
        if (!listaUsuarios || listaUsuarios.length === 0) return null;

        const descriptoresEtiquetados = listaUsuarios.map(usuario => {
            if (usuario.vector && usuario.vector.length === 128) {
                const descriptorFloat32 = new Float32Array(usuario.vector);
                return new faceapi.LabeledFaceDescriptors(usuario.nombre, [descriptorFloat32]);
            }
            return null;
        }).filter(el => el !== null);

        if (descriptoresEtiquetados.length === 0) return null;
        return new faceapi.FaceMatcher(descriptoresEtiquetados, TOLERANCIA);
    }

    function iniciarSeguimientoFacial() {
        if (lienzoIA) return; 

        lienzoIA = faceapi.createCanvasFromMedia(video);
        const contenedor = document.querySelector('.contenedor-camara');
        if (contenedor) {
            contenedor.appendChild(lienzoIA);
        }
        
        const tamanoVisualizacion = { width: video.offsetWidth, height: video.offsetHeight };
        faceapi.matchDimensions(lienzoIA, tamanoVisualizacion);

        const FPS_OBJETIVO = 6; 
        const intervaloTiempo = 1000 / FPS_OBJETIVO;
        let ultimaEjecucion = 0;

        async function renderizarCuadro(tiempoActual) {
            if (video.paused || video.ended) return;

            if (tiempoActual - ultimaEjecucion >= intervaloTiempo) {
                ultimaEjecucion = tiempoActual;

                const detecciones = await faceapi.detectAllFaces(
                    video, 
                    new faceapi.TinyFaceDetectorOptions({ inputSize: 160, scoreThreshold: 0.5 })
                ).withFaceLandmarks();
                
                const contexto = lienzoIA.getContext('2d');
                contexto.clearRect(0, 0, lienzoIA.width, lienzoIA.height);

                const dimensionesActuales = { width: video.offsetWidth, height: video.offsetHeight };
                if (lienzoIA.width !== dimensionesActuales.width || lienzoIA.height !== dimensionesActuales.height) {
                    faceapi.matchDimensions(lienzoIA, dimensionesActuales);
                }

                if (detecciones && detecciones.length > 0) {
                    actualizarEstado("Rostro Detectado", "green");
                    const resultadosRedimensionados = faceapi.resizeResults(detecciones, dimensionesActuales);
                    faceapi.draw.drawDetections(lienzoIA, resultadosRedimensionados);
                    faceapi.draw.drawFaceLandmarks(lienzoIA, resultadosRedimensionados);
                } else {
                    actualizarEstado("Buscando rostro...", "black");
                }

                if (faceapi.tf && faceapi.tf.engine) {
                    faceapi.tf.engine().startScope();
                    faceapi.tf.engine().endScope();
                }
            }
            
            idSeguimiento = requestAnimationFrame(renderizarCuadro);
        }

        idSeguimiento = requestAnimationFrame(renderizarCuadro);
    }

    async function tomarCaptura() {
        if (!comparadorRostros) return;

        const divResultados = document.getElementById('resultados');
        btnCapturar.disabled = true;
        divResultados.innerHTML = '<p class="text-warning">Comprobando identidad y calculando vector biométrico...</p>';

        const anchoReal = video.videoWidth || video.offsetWidth;
        const altoReal = video.videoHeight || video.offsetHeight;

        if (anchoReal === 0 || altoReal === 0) {
            divResultados.innerHTML = '<h5 class="text-danger">Error con la señal de la cámara.</h5>';
            btnCapturar.disabled = false;
            return;
        }

        const canvasCaptura = document.createElement('canvas');
        canvasCaptura.width = anchoReal;
        canvasCaptura.height = altoReal;
        const ctx = canvasCaptura.getContext('2d');
        ctx.drawImage(video, 0, 0, canvasCaptura.width, canvasCaptura.height);

        let deteccionCamara = await faceapi.detectSingleFace(canvasCaptura, new faceapi.SsdMobilenetv1Options({ minConfidence: 0.4 }))
                                           .withFaceLandmarks()
                                           .withFaceDescriptor();

        if (!deteccionCamara) {
            deteccionCamara = await faceapi.detectSingleFace(canvasCaptura, new faceapi.TinyFaceDetectorOptions({ inputSize: 224, scoreThreshold: 0.4 }))
                                               .withFaceLandmarks()
                                               .withFaceDescriptor();
        }

        if (!deteccionCamara) {
            divResultados.innerHTML = '<h5 class="text-danger">No se ha detectado el rostro. Intenta con mejor iluminación.</h5>';
            btnCapturar.disabled = false;
            return;
        }

        const coincidencia = comparadorRostros.findBestMatch(deteccionCamara.descriptor);
        const distancia = coincidencia.distance;
        const porcentaje = calcularPorcentajeSimilitud(distancia, TOLERANCIA);

        if (coincidencia.label !== 'unknown') {
            cancelAnimationFrame(idSeguimiento);

            divResultados.innerHTML = `
                <div class="card p-3 border-success text-left" style="background-color: #f4fff6;">
                    <h4 class="text-success font-weight-bold mb-1">
                        <i class="fas fa-check-circle"></i> IDENTIDAD VERIFICADA
                    </h4>
                    <p class="mb-2 text-dark">Usuario Detectado: <b>${coincidencia.label}</b></p>
                    
                    <div class="d-flex justify-content-between mb-1 small text-dark">
                        <span>Similitud Biométrica: <b>${porcentaje}%</b></span>
                        <span>Distancia Euclidiana: <code>${distancia.toFixed(4)}</code></span>
                    </div>
                    
                    <div class="progress mb-2" style="height: 12px;">
                        <div class="progress-bar bg-success" role="progressbar" 
                             style="width: ${porcentaje}%;" aria-valuenow="${porcentaje}" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                    <small class="text-muted">Confirmando verificación en el servidor...</small>
                </div>
            `;

            try {
                const resp = await fetch('modelo/procesar_verificacion.php', { method: 'POST' });
                const data = await resp.json();

                if (resp.ok && data.ok) {
                    setTimeout(() => { window.location.href = "contrato.php"; }, 2000);
                } else {
                    divResultados.innerHTML += `
                        <p class="text-danger mt-2 small">${data.error || 'No se pudo registrar la sesión.'}</p>
                    `;
                    btnCapturar.disabled = false;
                }
            } catch (e) {
                console.error('Error de red al actualizar la verificación', e);
                divResultados.innerHTML += `
                    <p class="text-danger mt-2 small">Error de conexión con el servidor.</p>
                `;
                btnCapturar.disabled = false;
            }
        } else {
            divResultados.innerHTML = `
                <div class="card p-3 border-danger text-left" style="background-color: #fff4f4;">
                    <h4 class="text-danger font-weight-bold mb-1">
                        <i class="fas fa-times-circle"></i> ACCESO DENEGADO
                    </h4>
                    <div class="d-flex justify-content-between mb-1 small text-dark">
                        <span>Coincidencia Máxima: <b>${porcentaje}%</b></span>
                        <span>Distancia Mínima: <code>${distancia.toFixed(4)}</code></span>
                    </div>
                    <div class="progress mb-2" style="height: 12px;">
                        <div class="progress-bar bg-danger" role="progressbar" 
                             style="width: ${porcentaje}%;" aria-valuenow="${porcentaje}" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                    <small class="text-muted">El usuario no coincide con las firmas registradas en la base de datos.</small>
                </div>
            `;
            btnCapturar.disabled = false;
        }
    }
</script>
</body>
</html>