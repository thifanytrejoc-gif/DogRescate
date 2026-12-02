<?php
session_start();

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $carpeta_destino = "../img/perros/"; 
    if (!file_exists($carpeta_destino)) {
        mkdir($carpeta_destino, 0777, true);
    }

    $nombre_foto = time() . "_" . $_FILES['foto']['name'];
    $ruta_temporal = $_FILES['foto']['tmp_name'];
    $ruta_final = $carpeta_destino . $nombre_foto;

    if (move_uploaded_file($ruta_temporal, $ruta_final)) {
        

        if (!isset($_SESSION['catalogo_mascotas'])) {
            $_SESSION['catalogo_mascotas'] = [];
        }

        $nueva_mascota = [
            'nombre'      => $_POST['nombre'],
            'raza'        => $_POST['raza'],
            'edad'        => $_POST['edad'],
            'tamano'      => $_POST['tamano'],
            'energia'     => $_POST['energia'],
            'descripcion' => $_POST['descripcion'],
            'foto'        => "img/perros/" . $nombre_foto 
        ];

    
        $_SESSION['catalogo_mascotas'][] = $nueva_mascota;

        header("Location: ../perros.php?registro=exito");
        exit();

    } else {
        echo "Error al subir la imagen.";
    }
}