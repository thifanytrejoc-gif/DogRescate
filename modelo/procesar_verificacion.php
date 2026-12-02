<?php
session_start();
require_once 'conexion.php';
header('Content-Type: application/json');

if (!isset($_SESSION['id_usuario'])) {
    http_response_code(403);
    echo json_encode(['ok' => false, 'error' => 'Sesión inválida']);
    exit();
}

$id_usuario = $_SESSION['id_usuario'];

$stmt = mysqli_prepare($enlace, "
    SELECT id_solicitud FROM solicitudes_adopcion
    WHERE id_usuario = ? AND estado = 'Pendiente de Escaneo'
    ORDER BY fecha_solicitud DESC
    LIMIT 1
");
mysqli_stmt_bind_param($stmt, "i", $id_usuario);
mysqli_stmt_execute($stmt);
$resultado = mysqli_stmt_get_result($stmt);
$fila = mysqli_fetch_assoc($resultado);

if (!$fila) {
    echo json_encode(['ok' => false, 'error' => 'No hay solicitud pendiente de escaneo para este usuario']);
    exit();
}

$id_solicitud = $fila['id_solicitud'];

$stmt2 = mysqli_prepare($enlace, "UPDATE solicitudes_adopcion SET identidad_verificada = 1, estado = 'Verificado' WHERE id_solicitud = ?");
mysqli_stmt_bind_param($stmt2, "i", $id_solicitud);
mysqli_stmt_execute($stmt2);

$_SESSION['id_solicitud'] = $id_solicitud;

echo json_encode(['ok' => mysqli_stmt_affected_rows($stmt2) > 0, 'id_solicitud' => $id_solicitud]);