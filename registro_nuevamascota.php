<?php
session_start();
require_once 'modelo/conexion.php';

// Solo el admin puede entrar aquí
if (!isset($_SESSION['rol']) || $_SESSION['rol'] !== 'admin') {
    header("Location: ../login.php");
    exit();
}

$mensaje = "";
$buscar = "";
$datos_where = ""; // para el buscador

if (isset($_POST['btn'])) {
    $id          = isset($_POST['id']) ? (int)$_POST['id'] : 0;
    $nombre      = $_POST['nombre'] ?? '';
    $raza        = $_POST['raza'] ?? '';
    $edad        = isset($_POST['edad']) ? (int)$_POST['edad'] : null;
    $tamano      = $_POST['tamano'] ?? 'Mediano';
    $energia     = $_POST['energia'] ?? 'Medio';
    $descripcion = $_POST['descripcion'] ?? '';
    $foto        = $_POST['foto'] ?? '';

    switch ($_POST['btn']) {

        case "insertar":
            $stmt = "INSERT INTO mascotas 
                (nombre_perro, raza_perro, edad_perro, tamano_perro, nivel_perro, historia_perro, archivo_perro, estado)
                VALUES (
                    '$nombre',
                    '$raza',
                    '$edad',
                    '$tamano',
                    '$energia',
                    '$descripcion',
                    '$foto',
                    'Disponible'
                )";

            $ok = mysqli_query($enlace, $stmt);
            $mensaje = $ok ? "Mascota insertada correctamente." : "Error al insertar: " . mysqli_error($enlace);
            break;

        case "actualizar":
            $stmt = "UPDATE mascotas SET
                    nombre_perro='$nombre',
                    raza_perro='$raza',
                    edad_perro='$edad',
                    tamano_perro='$tamano',
                    nivel_perro='$energia',
                    historia_perro='$descripcion',
                    archivo_perro='$foto'
                WHERE id_mascota='$id'";

            $ok = mysqli_query($enlace, $stmt);
            $mensaje = $ok ? "Mascota actualizada correctamente." : "Error al actualizar: " . mysqli_error($enlace);
            break;

        case "eliminar":
            $stmt = "DELETE FROM mascotas WHERE id_mascota='$id'";

            $ok = mysqli_query($enlace, $stmt);
            $mensaje = $ok ? "Mascota eliminada correctamente." : "Error al eliminar: " . mysqli_error($enlace);
            break;

        case "buscar":
            $buscar = trim($_POST['txtbuscar'] ?? '');
            break;
    }
}

// Consulta de listado (siempre con prepared statement, incluso el buscador)
if ($buscar !== "") {

    $stmt = "SELECT * FROM mascotas
            WHERE id_mascota LIKE '%$buscar%'
            OR nombre_perro LIKE '%$buscar%'";

    $resultado = mysqli_query($enlace, $stmt);

} else {

    $resultado = mysqli_query($enlace, "SELECT * FROM mascotas ORDER BY id_mascota DESC");

}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link rel="stylesheet" href="css/bootstrap.css">
    <link href="https://fonts.googleapis.com/css?family=Poppins:600;700&display=swap" rel="stylesheet">
    <title>Registrar Mascota</title>
    <style>
        body { background-color: #f8f9fa; font-family: 'Poppins', sans-serif; padding: 20px; }
        .form-card { background: #fff; width: 100%; max-width: 700px; padding: 40px; border-radius: 25px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin: 0 auto 30px; }
        .title { text-align: center; color: #f27121; font-weight: 700; margin-bottom: 30px; font-size: 2.2rem; display: flex; justify-content: center; align-items: center; gap: 10px; }
        .input-group-custom { margin-bottom: 15px; }
        .input-group-custom label { font-size: 0.9rem; color: #555; font-weight: 600; margin-bottom: 5px; display: block; }
        .form-control-custom { border: 1px solid #ddd; border-radius: 10px; padding: 12px; width: 100%; transition: 0.3s; font-family: 'Poppins', sans-serif; font-size: 0.95rem; }
        .form-control-custom:focus { border-color: #f27121; outline: none; box-shadow: 0 0 5px rgba(242,113, 33, 0.2); }
        .row-custom { display: flex; gap: 15px; margin-bottom: 15px; }
        .row-custom > div { flex: 1; }
        textarea.form-control-custom { resize: none; }
        .botones button, .botones input[type=submit] { padding: 10px 18px; border-radius: 20px; border: none; margin: 5px 5px 0 0; font-weight: 600; cursor: pointer; }
        button[value=insertar] { background:#28a745; color:#fff; }
        button[value=actualizar] { background:#f27121; color:#fff; }
        button[value=eliminar] { background:#dc3545; color:#fff; }
        table { width:100%; max-width: 1000px; margin: 0 auto; background:#fff; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 8px; font-size: 0.85rem; text-align: left; }
        thead th { background: #f27121; color: #fff; }
        img.mini { width: 60px; height: 60px; object-fit: cover; border-radius: 8px; }
    </style>
</head>
<body>

<div class="form-card">
    <h2 class="title">🐾 Registrar Mascota</h2>

    <form action="" method="POST">

        <div class="row-custom">
            <div class="input-group-custom">
                <label>ID (solo para Actualizar/Eliminar)</label>
                <input type="number" name="id" class="form-control-custom">
            </div>
            <div class="input-group-custom">
                <label>Nombre del Perro</label>
                <input type="text" name="nombre" class="form-control-custom" placeholder="Ej: Bobby">
            </div>
            <div class="input-group-custom">
                <label>Raza</label>
                <input type="text" name="raza" class="form-control-custom" placeholder="Ej: Beagle">
            </div>
        </div>

        <div class="row-custom">
            <div class="input-group-custom">
                <label>Edad (Años)</label>
                <input type="number" name="edad" class="form-control-custom" placeholder="Ej: 2">
            </div>
            <div class="input-group-custom">
                <label>Tamaño</label>
                <select name="tamano" class="form-control-custom">
                    <option value="Pequeño">Pequeño</option>
                    <option value="Mediano">Mediano</option>
                    <option value="Grande">Grande</option>
                </select>
            </div>
        </div>

        <div class="input-group-custom">
            <label>Nivel de Energía</label>
            <select name="energia" class="form-control-custom">
                <option value="Bajo">Bajo (Tranquilo/Senior)</option>
                <option value="Medio">Medio (Activo normal)</option>
                <option value="Alto">Alto (Requiere mucho ejercicio)</option>
            </select>
        </div>

        <div class="input-group-custom">
            <label>Descripción / Historia</label>
            <textarea name="descripcion" class="form-control-custom" rows="3" placeholder="Cuenta un poco sobre su personalidad..."></textarea>
        </div>

        <div class="input-group-custom">
            <label>URL de la Foto</label>
            <input type="text" name="foto" class="form-control-custom" placeholder="https://... o img/perros/archivo.jpg">
        </div>

        <section class="botones">
            <button type="submit" name="btn" value="insertar">INSERTAR</button>
            <button type="submit" name="btn" value="actualizar">ACTUALIZAR</button>
            <button type="submit" name="btn" value="eliminar">ELIMINAR</button>
            <button type="reset">LIMPIAR</button>
        </section>
    </form>

    <hr>

    <form action="" method="POST" style="display:flex; gap:10px;">
        <input type="text" name="txtbuscar" class="form-control-custom" placeholder="Buscar por ID o nombre..." value="<?php echo htmlspecialchars($buscar); ?>">
        <input type="submit" name="btn" value="buscar" class="form-control-custom" style="max-width:120px; cursor:pointer; background:#333; color:#fff;">
    </form>

    <?php if ($mensaje): ?>
        <p style="text-align:center; color:#f27121; font-weight:bold; margin-top:15px;"><?= htmlspecialchars($mensaje) ?></p>
    <?php endif; ?>

    <a href="mi_perfil.php" class="text-center d-block mt-3 text-muted" style="text-decoration:none; font-size:0.85rem;">← Volver al panel</a>
</div>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Foto</th>
            <th>Nombre</th>
            <th>Raza</th>
            <th>Edad</th>
            <th>Tamaño</th>
            <th>Energía</th>
            <th>Estado</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($fila = mysqli_fetch_assoc($resultado)): ?>
        <tr>
            <td><?= $fila['id_mascota'] ?></td>
            <td><img src="<?= htmlspecialchars($fila['archivo_perro']) ?>" class="mini"></td>
            <td><?= htmlspecialchars($fila['nombre_perro']) ?></td>
            <td><?= htmlspecialchars($fila['raza_perro']) ?></td>
            <td><?= $fila['edad_perro'] ?></td>
            <td><?= htmlspecialchars($fila['tamano_perro']) ?></td>
            <td><?= htmlspecialchars($fila['nivel_perro']) ?></td>
            <td><?= htmlspecialchars($fila['estado']) ?></td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

</body>
</html>