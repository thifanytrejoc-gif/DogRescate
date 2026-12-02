<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Captura de Rostro</title>
    <link rel="stylesheet" href="css/bootstrap.css">
    <link href="https://fonts.googleapis.com/css?family=Poppins:600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/biometria.css">
    <script defer src="js/face-api.js"></script>
</head>
<body>

<div class="carta-verificacion">
    <h2 class="titulo-principal">Captura de Rostro</h2>
    <div id="estado" class="estado-cargando">Iniciando cámara y modelo de reconocimiento</div>
    <p class="text-muted texto-sub">Posiciónate frente a la cámara para generar tu vector biométrico.</p>

    <div class="contenedor-camara mb-3">
        <video id="video" autoplay muted playsinline></video>
    </div>

    <button type="button" id="btn_capturar" class="btn-verificar" onclick="extraerVector()" disabled>
        ESPERANDO ROSTRO...
    </button>
</div>

<script>
    const video = document.getElementById('video');
    const btnCapturar = document.getElementById('btn_capturar');
    const estado = document.getElementById('estado');

    let detectorPrincipal;
    let detectorAlternativo;
    let monitoreando = false;

    function actualizarEstado(mensaje, color = 'black') {
        if (estado) {
            estado.innerHTML = mensaje;
            estado.style.color = color;
        }
    }

    async function iniciarCamara() {
        try {
            if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
                actualizarEstado("Tu navegador no soporta el acceso a la cámara", "red");
                return;
            }

            const stream = await navigator.mediaDevices.getUserMedia({ 
                video: { width: { ideal: 640 }, height: { ideal: 480 }, facingMode: "user" } 
            });
            video.srcObject = stream;
            
            await video.play().catch(e => console.warn("Autoplay bloqueado:", e));
        } catch (err) {
            actualizarEstado("No se pudo acceder a la cámara o fue denegado el permiso.", "red");
            console.error("Error de cámara:", err);
        }
    }

    window.addEventListener('DOMContentLoaded', async () => {
        await iniciarCamara();
        try {
            const URL_M = 'modelos_reconocimiento/';
            await Promise.all([
                faceapi.nets.ssdMobilenetv1.loadFromUri(URL_M),
                faceapi.nets.tinyFaceDetector.loadFromUri(URL_M),
                faceapi.nets.faceLandmark68Net.loadFromUri(URL_M),
                faceapi.nets.faceRecognitionNet.loadFromUri(URL_M)
            ]);
            detectorPrincipal = new faceapi.SsdMobilenetv1Options({ minConfidence: 0.3 });
            detectorAlternativo = new faceapi.TinyFaceDetectorOptions({ inputSize: 224, scoreThreshold: 0.3 });
            actualizarEstado("IA lista. Posiciónate frente a la cámara.", "black");
            if (!monitoreando) {
                monitoreando = true;
                monitorearRostro();
            }
        } catch (error) {
            actualizarEstado("Error cargando los modelos. Revisa la consola (F12).", "red");
            console.error("Error al cargar modelos face-api:", error);
        }
    });

    async function monitorearRostro() {
        if (video.videoWidth > 0 && video.videoHeight > 0 && !video.paused) {
            try {
                let deteccion = await faceapi.detectSingleFace(video, detectorPrincipal);

                if (!deteccion) {
                    deteccion = await faceapi.detectSingleFace(video, detectorAlternativo);
                }

                if (deteccion) {
                    actualizarEstado("Rostro Enfocado", "green");
                    btnCapturar.disabled = false;
                    btnCapturar.innerText = "REGISTRAR CARA Y GENERAR VECTOR";
                } else {
                    actualizarEstado("Buscando rostro...", "black");
                    btnCapturar.disabled = true;
                    btnCapturar.innerText = "ESPERANDO ROSTRO...";
                }
            } catch (err) {
                console.error("Error en bucle de detección:", err);
            }
        }

        setTimeout(monitorearRostro, 300);
    }

    async function extraerVector() {
        btnCapturar.disabled = true;
        actualizarEstado("Generando el vector matemático de su rostro...", "orange");

        const canvas = document.createElement('canvas');
        canvas.width = video.videoWidth || 640;
        canvas.height = video.videoHeight || 480;
        const ctx = canvas.getContext('2d');
        ctx.translate(canvas.width, 0);
        ctx.scale(-1, 1);
        ctx.drawImage(video, 0, 0, canvas.width, canvas.height);
        
        const fotoBase64 = canvas.toDataURL('image/jpeg', 0.9);

        try {
            let deteccion = await faceapi.detectSingleFace(canvas, detectorPrincipal)
                .withFaceLandmarks()
                .withFaceDescriptor();

            if (!deteccion) {
                deteccion = await faceapi.detectSingleFace(canvas, detectorAlternativo)
                    .withFaceLandmarks()
                    .withFaceDescriptor();
            }

            if (deteccion) {
                const vectorArray = Array.from(deteccion.descriptor);
                
                if (window.opener) {
                    window.opener.postMessage({
                        tipo: 'FACIAL_DATA',
                        foto: fotoBase64,
                        vector: JSON.stringify(vectorArray)
                    }, '*');
                    window.close();
                } else {
                    alert("Error: No se detectó la ventana principal.");
                    btnCapturar.disabled = false;
                }
            } else {
                actualizarEstado("No se logró calcular las facciones. Intenta con mejor luz.", "red");
                btnCapturar.disabled = false;
            }
        } catch (e) {
            console.error("Error extrayendo vector:", e);
            actualizarEstado("Ocurrió un error al procesar el rostro.", "red");
            btnCapturar.disabled = false;
        }
    }
</script>
</body>
</html>