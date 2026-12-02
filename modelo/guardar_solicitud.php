<?php
session_start();

if (!isset($_SESSION['id_usuario'])) {
    header("Location: ../login.php");
    exit();
}

require_once __DIR__ . '/conexion.php';

$id_mascota = isset($_POST['mascota']) ? (int)$_POST['mascota'] : 0;
$vivienda   = isset($_POST['vivienda']) ? $_POST['vivienda'] : '';
$horas_solo = isset($_POST['horas_solo']) ? (int)$_POST['horas_solo'] : -1;

if ($id_mascota > 0 && !empty($vivienda) && $horas_solo >= 0) {

    $id_usuario = $_SESSION['id_usuario'];

    $stmt = mysqli_prepare($enlace, "
        SELECT id_solicitud, estado, identidad_verificada
        FROM solicitudes_adopcion
        WHERE id_usuario = ? AND id_mascota = ? AND estado != 'Rechazado'
        ORDER BY fecha_solicitud DESC
        LIMIT 1
    ");
    mysqli_stmt_bind_param($stmt, "ii", $id_usuario, $id_mascota);
    mysqli_stmt_execute($stmt);
    $resultado = mysqli_stmt_get_result($stmt);
    $existente = mysqli_fetch_assoc($resultado);

    if ($existente) {

        $_SESSION['id_solicitud'] = $existente['id_solicitud'];

        if ($existente['identidad_verificada']) {
        
            header("Location: ../finalizar_adopcion.php");
        } else {
        
            header("Location: ../reconocimiento_facial.php");
        }
        exit();
    }

    $stmt2 = mysqli_prepare($enlace, "INSERT INTO solicitudes_adopcion (id_usuario, id_mascota, tipo_vivienda, horas_solo) VALUES (?, ?, ?, ?)");
    mysqli_stmt_bind_param($stmt2, "iisi", $id_usuario, $id_mascota, $vivienda, $horas_solo);

    if (mysqli_stmt_execute($stmt2)) {
        $_SESSION['id_solicitud'] = mysqli_insert_id($enlace);
        header("Location: ../reconocimiento_facial.php");
        exit();
    } else {
        header("Location: ../proceso_adopcion.php?error=1");
        exit();
    }

} else {
    header("Location: ../perros.php");
    exit();
}