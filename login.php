<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (isset($_SESSION['usuario'])) {
    header("Location: index.php");
    exit();
}

require_once 'modelo/conexion.php';

$error_message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST["btningresar"])) {
    $user = trim($_POST["usuario"]);
    $pass = $_POST["password"];

    if (!empty($user) && !empty($pass)) {

        $stmt = mysqli_prepare($enlace, "SELECT id_usuario, nombre_completo, usuario, password, rol FROM usuarios WHERE usuario = ?");
        mysqli_stmt_bind_param($stmt, "s", $user);
        mysqli_stmt_execute($stmt);
        $resultado = mysqli_stmt_get_result($stmt);
        $fila = mysqli_fetch_assoc($resultado);

        if ($fila && password_verify($pass, $fila['password'])) {
           
            $_SESSION['id_usuario'] = $fila['id_usuario'];
            $_SESSION['usuario']    = $fila['usuario'];
            $_SESSION['nombre']     = $fila['nombre_completo'];
            $_SESSION['rol']        = $fila['rol'];

            header("Location: index.php");
            exit();
        } else {
            $error_message = "Usuario o contraseña incorrectos.";
        }

    } else {
        $error_message = "Usuario y contraseña son obligatorios.";
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
   <meta charset="utf-8">
   <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
   
   <link rel="stylesheet" href="css/bootstrap.css">
   <link rel="stylesheet" href="css/style.css">
   <link rel="stylesheet" href="styles.css">
   <link href="https://fonts.googleapis.com/css?family=Poppins:600&display=swap" rel="stylesheet">
   
   <title>Inicio de sesión - Dog Rescate</title>
</head>

<body>

    <?php include 'modelo/header.php'; ?>

    <div class="main-content">
        <img class="wave" src="img/wave1.png">
        <div class="container">
            <div class="img">
                <img src="img/bg.svg">
            </div>
            <div class="login-content">
                <form method="POST" action="">
                    <center><img src="img/avatarnaranja.svg" class="avatar" style="height: 100px;"></center>
                    <h2 class="title">BIENVENIDO</h2>

                    <?php if($error_message !== ""): ?>
                        <div class="alert alert-danger"><?php echo $error_message; ?></div>
                    <?php endif; ?>

                    <div class="input-div one">
                        <div class="i"><i class="fas fa-user"></i></div>
                        <div class="div">
                            <h5>Usuario</h5>
                            <input type="text" class="input" name="usuario" required>
                        </div>
                    </div>

                    <div class="input-div pass">
                        <div class="i"><i class="fas fa-lock"></i></div>
                        <div class="div">
                            <h5>Contraseña</h5>
                            <input type="password" class="input" name="password" required>
                        </div>
                    </div>

                    <div class="text-right mb-3">
                        <a href="registro_adoptante.php" class="registrarse-link" style="text-decoration:none; color:#999;">Registrarse</a>
                    </div>

                    <input  style="display: block; background: #28a745; color: white; padding: 12px; border-radius: 30px; text-decoration: none; font-weight: bold; text-align: center;"name="btningresar" class="btn" type="submit" value="INICIAR SESIÓN">

                    
                    
                    
                </form>
            </div>
        </div>
    </div>

    <script src="js/fontawesome.js"></script>
    <script src="js/main.js"></script>

    <?php include 'modelo/footer.php'; ?>

</body>
</html>