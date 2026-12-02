<?php
session_start();
require_once 'modelo/conexion.php';

$error_message = "";
$exito = false;

if (!empty($_POST["btnregistrar"])) {
    if (empty($_POST["nombre"]) || empty($_POST["usuario"]) || empty($_POST["password"]) || empty($_POST["dni"]) || empty($_POST["vector_facial"])) {
        $error_message = "TODOS LOS CAMPOS Y LA ESCANEO FACIAL SON OBLIGATORIOS";
    } else {

        $nombre     = trim($_POST["nombre"]);
        $usuario    = trim($_POST["usuario"]);
        $dni        = trim($_POST["dni"]);
        $pass_hash  = password_hash($_POST["password"], PASSWORD_DEFAULT);
        $vector_json = $_POST["vector_facial"];
        $foto_base64 = $_POST["foto_base64_hidden"];

        $stmt = "SELECT id_usuario
                FROM usuarios
                WHERE usuario = '$usuario'
                OR dni = '$dni'";

        $resultado = mysqli_query($enlace, $stmt);

        if (mysqli_num_rows($resultado) > 0) {

            $error_message = "Ese usuario o DNI ya está registrado.";

        } else {

            $ruta_foto = "";

            if (!empty($foto_base64)) {

                if (!file_exists("caras")) {
                    mkdir("caras", 0777, true);
                }

                $ruta_foto = "caras/" . $dni . ".jpg";

                $fotoLimpia = str_replace("data:image/jpeg;base64,", "", $foto_base64);
                $fotoLimpia = str_replace(" ", "+", $fotoLimpia);

                file_put_contents($ruta_foto, base64_decode($fotoLimpia));

                $ruta_foto = mysqli_real_escape_string($enlace, $ruta_foto);
            }

            $stmt = "INSERT INTO usuarios
                    (nombre_completo, usuario, password, dni, foto_facial, vector_facial, rol)
                    VALUES
                    (
                        '$nombre',
                        '$usuario',
                        '$pass_hash',
                        '$dni',
                        '$ruta_foto',
                        '$vector_json',
                        'usuario'
                    )";

            if (mysqli_query($enlace, $stmt)) {

                $exito = true;
                header("refresh:2;url=login.php");

            } else {

                $error_message = "Error al registrar: " . mysqli_error($enlace);

            }
        }
    }
}

include 'modelo/header.php'; 
?>

<?php if ($exito): ?>
    <div style='background:green; color:white; padding:20px; position:fixed; top:80px; width:100%; z-index:9999; text-align:center;'>
        ¡REGISTRO EXITOSO CON VECTOR FACIAL! Redirigiendo...
    </div>
<?php elseif ($error_message): ?>
    <div style='background:orange; color:black; padding:20px; position:fixed; top:80px; width:100%; z-index:9999; text-align:center;'>
        <?php echo htmlspecialchars($error_message); ?>
    </div>
<?php endif; ?>

<style>
    body { background-color: #f8f9fa; }
    .registro-wrapper { min-height: 90vh; display: flex; justify-content: center; align-items: center; padding-top: 100px; padding-bottom: 50px; }
    .form-card { background: #fff; padding: 40px; border-radius: 25px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); width: 100%; max-width: 500px; }
    .input-div { margin: 20px 0; border-bottom: 2px solid #d9d9d9; display: grid; grid-template-columns: 10% 90%; padding: 5px 0; }
    .input-field { width: 100%; border: none; outline: none; background: none; padding: 0.5rem 0.7rem; font-size: 1.1rem; color: #555; }
    .btn-registro { width: 100%; height: 50px; border-radius: 25px; background-image: linear-gradient(to right, #f27121, #e94057, #f27121); color: #fff; font-weight: 600; cursor: pointer; border: none; margin-top: 20px; }
    .btn-camara { width: 100%; padding: 12px; border-radius: 12px; border: 2px dashed #f27121; background: #fff; color: #f27121; font-weight: bold; cursor: pointer; }
    .btn-camara.registrado { border-color: #28a745; color: #28a745; background: #e8f8ec; }
</style>

<div class="registro-wrapper">
    <div class="form-card">
        <form method="post" action="">
            <h2 class="text-center mb-4" style="font-weight: 700;">REGISTRO ADOPTANTE</h2>
            
            <div class="input-div"><div class="i"><i class="fas fa-user"></i></div>
                <input type="text" class="input-field" name="nombre" placeholder="Nombre Completo" required>
            </div>

            <div class="input-div"><div class="i"><i class="fas fa-id-card"></i></div>
                <input type="text" class="input-field" name="dni" placeholder="DNI / Identificación" required>
            </div>

            <div class="input-div"><div class="i"><i class="fas fa-at"></i></div>
                <input type="text" class="input-field" name="usuario" placeholder="Crea un Usuario" required>
            </div>

            <div class="input-div"><div class="i"><i class="fas fa-lock"></i></div>
                <input type="password" class="input-field" name="password" placeholder="Contraseña" required>
            </div>

            <!-- Datos Ocultos del Escaneo Biométrico -->
            <input type="hidden" id="vector_facial" name="vector_facial" required>
            <input type="hidden" id="foto_base64_hidden" name="foto_base64_hidden">

            <div class="mt-4">
                <button type="button" id="btn_abrir_camara" class="btn-camara" onclick="abrirEscaner()">
                    <i class="fas fa-camera mr-2"></i> ESCANEAR Y REGISTRAR CARA
                </button>
            </div>

            <button name="btnregistrar" value="ok" class="btn-registro" type="submit">
                REGISTRARME
            </button>
        </form>
    </div>
</div>

<script src="js/fontawesome.js"></script>
<script>
    function abrirEscaner() {
        const width = 550, height = 650;
        const left = (screen.width / 2) - (width / 2);
        const top = (screen.height / 2) - (height / 2);
        window.open('capturar_foto_vector.php', 'CapturaFacial', `width=${width},height=${height},top=${top},left=${left}`);
    }
    
    window.addEventListener('message', function(event) {
        if (event.data && event.data.tipo === 'FACIAL_DATA') {
            document.getElementById('vector_facial').value = event.data.vector;
            document.getElementById('foto_base64_hidden').value = event.data.foto;
            
            const btn = document.getElementById('btn_abrir_camara');
            btn.classList.add('registrado');
            btn.innerHTML = '<i class="fas fa-check-circle mr-2"></i> CARA REGISTRADA (VECTOR LISTO)';
        }
    });
</script>

<?php include 'modelo/footer.php'; ?>