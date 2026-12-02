<?php
session_start();
require_once 'modelo/conexion.php';

if (!isset($_SESSION['rol']) || $_SESSION['rol'] !== 'admin') {
    header("Location: login.php");
    exit();
}

$mensaje = "";
$tipo_mensaje = "ok"; // ok | error
$buscar = "";


if (isset($_POST['accion']) && $_POST['accion'] === 'cambiar_rol' && isset($_POST['id_usuario'])) {

    $id_usuario = (int)$_POST['id_usuario'];
    $nuevo_rol = ($_POST['nuevo_rol'] === 'admin') ? 'admin' : 'usuario';

    
    if ($id_usuario === (int)$_SESSION['id_usuario']) {

        $mensaje = "No puedes cambiar tu propio rol.";
        $tipo_mensaje = "error";

    } else {

        $stmt = "UPDATE usuarios
                SET rol = '$nuevo_rol'
                WHERE id_usuario = $id_usuario";

        mysqli_query($enlace, $stmt);

        $mensaje = "Rol actualizado correctamente.";
    }
}


// Eliminar usuario
if (isset($_POST['accion']) && $_POST['accion'] === 'eliminar' && isset($_POST['id_usuario'])) {

    $id_usuario = (int)$_POST['id_usuario'];

    if ($id_usuario === (int)$_SESSION['id_usuario']) {

        $mensaje = "No puedes eliminar tu propia cuenta.";
        $tipo_mensaje = "error";

    } else {

        // Revisar si tiene solicitudes
        $stmt = "SELECT COUNT(*) AS total
                FROM solicitudes_adopcion
                WHERE id_usuario = $id_usuario";

        $resultado = mysqli_query($enlace, $stmt);
        $fila = mysqli_fetch_assoc($resultado);

        if ($fila['total'] > 0) {

            $mensaje = "No se puede eliminar: este usuario tiene " . $fila['total'] . " solicitud(es) registrada(s). Elimina primero sus solicitudes si de verdad quieres borrarlo.";
            $tipo_mensaje = "error";

        } else {

            // Obtener la foto
            $stmt = "SELECT foto_facial
                    FROM usuarios
                    WHERE id_usuario = $id_usuario";

            $res2 = mysqli_query($enlace, $stmt);
            $u = mysqli_fetch_assoc($res2);

            if ($u && $u['foto_facial'] && file_exists($u['foto_facial'])) {
                unlink($u['foto_facial']);
            }

            // Eliminar usuario
            $stmt = "DELETE FROM usuarios
                    WHERE id_usuario = $id_usuario";

            mysqli_query($enlace, $stmt);

            $mensaje = "Usuario eliminado correctamente.";
        }
    }
}


// Buscar
if (isset($_POST['txtbuscar'])) {
    $buscar = trim($_POST['txtbuscar']);
}

if ($buscar !== "") {

    $stmt = "SELECT *
            FROM usuarios
            WHERE nombre_completo LIKE '%$buscar%'
               OR usuario LIKE '%$buscar%'
               OR dni LIKE '%$buscar%'
            ORDER BY fecha_registro DESC";

    $resultado = mysqli_query($enlace, $stmt);

} else {

    $resultado = mysqli_query($enlace, "SELECT * FROM usuarios ORDER BY fecha_registro DESC");

}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link rel="stylesheet" href="css/bootstrap.css">
    <link href="https://fonts.googleapis.com/css?family=Poppins:600;700&display=swap" rel="stylesheet">
    <title>Gestión de Usuarios</title>
    <style>
        body { background-color: #f8f9fa; font-family: 'Poppins', sans-serif; padding: 30px; }
        h2 { color: #f27121; font-weight: 700; text-align: center; margin-bottom: 25px; }
        .buscador { max-width: 1100px; margin: 0 auto 20px; display:flex; gap:10px; }
        .buscador input[type=text] { flex:1; padding: 10px 14px; border-radius: 10px; border: 1px solid #ddd; }
        .buscador input[type=submit] { padding: 10px 18px; border-radius: 10px; border:none; background:#333; color:#fff; cursor:pointer; }
        table { width:100%; max-width: 1100px; margin: 0 auto; background:#fff; border-collapse: collapse; border-radius: 12px; overflow: hidden; box-shadow: 0 5px 20px rgba(0,0,0,0.06); }
        th, td { border-bottom: 1px solid #eee; padding: 12px 10px; font-size: 0.85rem; text-align: left; vertical-align: middle; }
        thead th { background: #f27121; color: #fff; }
        .badge-rol { padding: 4px 12px; border-radius: 12px; font-size: 0.75rem; font-weight: 700; color:#fff; }
        .b-admin { background:#333; }
        .b-usuario { background:#6c757d; }
        select.rol-select { padding: 5px 8px; border-radius: 8px; border: 1px solid #ccc; font-size: 0.8rem; }
        .btn-accion { border: none; border-radius: 15px; padding: 6px 14px; font-size: 0.8rem; font-weight: 600; cursor: pointer; }
        .btn-guardar { background:#f27121; color:#fff; }
        .btn-borrar { background:#dc3545; color:#fff; }
        .mensaje { max-width: 1100px; margin: 0 auto 20px; text-align:center; padding: 12px; border-radius: 10px; }
        .msg-ok { background:#d4edda; color:#155724; }
        .msg-error { background:#f8d7da; color:#721c24; }
        .volver { display:block; text-align:center; margin-top: 20px; color:#999; text-decoration:none; }
        img.mini-foto { width: 40px; height: 40px; object-fit: cover; border-radius: 50%; }
    </style>
</head>
<body>

<h2>👤 Gestión de Usuarios</h2>

<?php if ($mensaje): ?>
    <div class="mensaje <?= $tipo_mensaje === 'error' ? 'msg-error' : 'msg-ok' ?>"><?= htmlspecialchars($mensaje) ?></div>
<?php endif; ?>

<form method="POST" class="buscador">
    <input type="text" name="txtbuscar" placeholder="Buscar por nombre, usuario o DNI..." value="<?= htmlspecialchars($buscar) ?>">
    <input type="submit" value="Buscar">
</form>

<table>
    <thead>
        <tr>
            <th>Foto</th>
            <th>Nombre</th>
            <th>Usuario</th>
            <th>DNI</th>
            <th>Rol</th>
            <th>Registrado</th>
            <th>Acciones</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($u = mysqli_fetch_assoc($resultado)): ?>
        <tr>
            <td>
                <?php if ($u['foto_facial']): ?>
                    <img src="<?= htmlspecialchars($u['foto_facial']) ?>" class="mini-foto">
                <?php else: ?>
                    —
                <?php endif; ?>
            </td>
            <td><?= htmlspecialchars($u['nombre_completo']) ?></td>
            <td>@<?= htmlspecialchars($u['usuario']) ?></td>
            <td><?= htmlspecialchars($u['dni']) ?></td>
            <td>
                <span class="badge-rol <?= $u['rol'] === 'admin' ? 'b-admin' : 'b-usuario' ?>">
                    <?= strtoupper($u['rol']) ?>
                </span>
            </td>
            <td><?= date('d/m/Y', strtotime($u['fecha_registro'])) ?></td>
            <td>
                <?php if ((int)$u['id_usuario'] !== (int)$_SESSION['id_usuario']): ?>
                    <form method="POST" style="display:inline-flex; gap:5px; align-items:center;">
                        <input type="hidden" name="id_usuario" value="<?= $u['id_usuario'] ?>">
                        <input type="hidden" name="accion" value="cambiar_rol">
                        <select name="nuevo_rol" class="rol-select">
                            <option value="usuario" <?= $u['rol'] === 'usuario' ? 'selected' : '' ?>>usuario</option>
                            <option value="admin" <?= $u['rol'] === 'admin' ? 'selected' : '' ?>>admin</option>
                        </select>
                        <button type="submit" class="btn-accion btn-guardar">Guardar</button>
                    </form>
                    <form method="POST" style="display:inline;" onsubmit="return confirm('¿Eliminar a <?= htmlspecialchars($u['nombre_completo']) ?>? Esto no se puede deshacer.');">
                        <input type="hidden" name="id_usuario" value="<?= $u['id_usuario'] ?>">
                        <button type="submit" name="accion" value="eliminar" class="btn-accion btn-borrar">Eliminar</button>
                    </form>
                <?php else: ?>
                    <span class="text-muted small">(Tú)</span>
                <?php endif; ?>
            </td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<a href="mi_perfil.php" class="volver">← Volver al panel</a>

</body>
</html>