<?php
session_start();
error_reporting(0);
header('Content-Type: application/json; charset=utf-8');

require_once 'modelo/conexion.php';

$usuarios_registrados = [];

$query = "SELECT dni, vector_facial FROM usuarios WHERE vector_facial IS NOT NULL AND vector_facial != ''";
$resultado = mysqli_query($enlace, $query);

if ($resultado) {
    while ($fila = mysqli_fetch_assoc($resultado)) {
        $vector = json_decode($fila['vector_facial'], true);
        if (is_array($vector)) {
            $usuarios_registrados[] = [
                'nombre' => $fila['dni'],
                'vector' => $vector
            ];
        }
    }
}

echo json_encode($usuarios_registrados);
?>