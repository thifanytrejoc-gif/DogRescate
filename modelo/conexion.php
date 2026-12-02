<?php

$enlace = mysqli_connect("localhost", "root", "", "refugiomascota");

if (!$enlace) {
    die("Error de conexión: " . mysqli_connect_error());
}

mysqli_set_charset($enlace, "utf8mb4");