<?php
session_start();
require_once 'modelo/conexion.php';

if (!isset($_SESSION['rol']) || $_SESSION['rol'] !== 'admin') {
    header("Location: login.php");
    exit();
}

$mensaje = "";

if (isset($_POST['accion']) && isset($_POST['id_solicitud'])) {

    $id_solicitud = (int)$_POST['id_solicitud'];
    $accion = $_POST['accion'];

    if ($accion === 'aprobar') {

        $stmt = "SELECT id_mascota, identidad_verificada, contrato_firmado, estado
                FROM solicitudes_adopcion
                WHERE id_solicitud = $id_solicitud";

        $resultado = mysqli_query($enlace, $stmt);
        $linea = mysqli_fetch_assoc($resultado);

        if ($linea && $linea['estado'] === 'Verificado' && $linea['identidad_verificada'] && $linea['contrato_firmado']) {

            $stmt = "UPDATE solicitudes_adopcion
                    SET estado = 'Aprobado'
                    WHERE id_solicitud = $id_solicitud";

            mysqli_query($enlace, $stmt);

            $id_mascota = $linea['id_mascota'];

            $stmt = "UPDATE mascotas
                    SET estado = 'Adoptado'
                    WHERE id_mascota = $id_mascota";

            mysqli_query($enlace, $stmt);

            $mensaje = "Solicitud #AD-" . str_pad($id_solicitud, 4, '0', STR_PAD_LEFT) . " aprobada.";

        } else {

            $mensaje = "No se pudo aprobar: la solicitud aún no cumple todos los requisitos (identidad y contrato).";

        }

    } elseif ($accion === 'rechazar') {

        $stmt = "UPDATE solicitudes_adopcion
                SET estado = 'Rechazado'
                WHERE id_solicitud = $id_solicitud";

        mysqli_query($enlace, $stmt);

        $mensaje = "Solicitud #AD-" . str_pad($id_solicitud, 4, '0', STR_PAD_LEFT) . " rechazada.";

    }
}

$resultado = mysqli_query($enlace, "
    SELECT s.id_solicitud, s.tipo_vivienda, s.horas_solo, s.identidad_verificada,
           s.contrato_firmado, s.estado, s.fecha_solicitud,
           u.nombre_completo, u.usuario, u.dni,
           m.nombre_perro
    FROM solicitudes_adopcion s
    JOIN usuarios u ON s.id_usuario = u.id_usuario
    JOIN mascotas m ON s.id_mascota = m.id_mascota
    ORDER BY s.fecha_solicitud DESC
");
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link rel="stylesheet" href="css/bootstrap.css">
    <link href="https://fonts.googleapis.com/css?family=Poppins:600;700&display=swap" rel="stylesheet">
    <title>Gestión de Solicitudes</title>
    <style>
        body { background-color: #f8f9fa; font-family: 'Poppins', sans-serif; padding: 30px; }
        h2 { color: #f27121; font-weight: 700; text-align: center; margin-bottom: 25px; }
        table { width:100%; max-width: 1250px; margin: 0 auto; background:#fff; border-collapse: collapse; border-radius: 12px; overflow: hidden; box-shadow: 0 5px 20px rgba(0,0,0,0.06); }
        th, td { border-bottom: 1px solid #eee; padding: 12px 10px; font-size: 0.85rem; text-align: left; vertical-align: middle; }
        thead th { background: #f27121; color: #fff; }
        .badge-estado { padding: 5px 12px; border-radius: 12px; font-size: 0.75rem; font-weight: 700; color: #fff; }
        .b-pendiente { background: #ffc107; color:#000; }
        .b-verificado { background: #17a2b8; }
        .b-aprobado { background: #28a745; }
        .b-rechazado { background: #dc3545; }
        .btn-accion { border: none; border-radius: 15px; padding: 6px 14px; font-size: 0.8rem; font-weight: 600; cursor: pointer; margin-right: 5px; }
        .btn-aprobar { background: #28a745; color: #fff; }
        .btn-rechazar { background: #dc3545; color: #fff; }
        .mensaje-ok { max-width: 1250px; margin: 0 auto 20px; text-align:center; background:#d4edda; color:#155724; padding: 12px; border-radius: 10px; }
        .volver { display:block; text-align:center; margin-top: 20px; color:#999; text-decoration:none; }
        .txt-falta { color: #999; font-size: 0.78rem; }
    </style>
</head>
<body>

<h2>📋 Gestión de Solicitudes de Adopción</h2>

<?php if ($mensaje): ?>
    <div class="mensaje-ok"><?= htmlspecialchars($mensaje) ?></div>
<?php endif; ?>

<table>
    <thead>
        <tr>
            <th>#</th>
            <th>Adoptante</th>
            <th>DNI</th>
            <th>Mascota</th>
            <th>Vivienda</th>
            <th>Horas solo</th>
            <th>Identidad</th>
            <th>Contrato</th>
            <th>Estado</th>
            <th>Fecha</th>
            <th>Acciones</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($linea = mysqli_fetch_assoc($resultado)): ?>
        <tr>
            <td>#AD-<?= str_pad($linea['id_solicitud'], 4, '0', STR_PAD_LEFT) ?></td>
            <td><?= htmlspecialchars($linea['nombre_completo']) ?><br><small class="text-muted">@<?= htmlspecialchars($linea['usuario']) ?></small></td>
            <td><?= htmlspecialchars($linea['dni']) ?></td>
            <td><strong style="color:#e94057;"><?= htmlspecialchars($linea['nombre_perro']) ?></strong></td>
            <td><?= htmlspecialchars($linea['tipo_vivienda']) ?></td>
            <td><?= $linea['horas_solo'] ?>h</td>
            <td><?= $linea['identidad_verificada'] ? '✅' : '⏳' ?></td>
            <td><?= $linea['contrato_firmado'] ? '✅' : '⏳' ?></td>
            <td>
                <?php
                $clase = 'b-pendiente';
                if ($linea['estado'] === 'Verificado') $clase = 'b-verificado';
                elseif ($linea['estado'] === 'Aprobado') $clase = 'b-aprobado';
                elseif ($linea['estado'] === 'Rechazado') $clase = 'b-rechazado';
                ?>
                <span class="badge-estado <?= $clase ?>"><?= htmlspecialchars($linea['estado']) ?></span>
            </td>
            <td><?= date('d/m/Y H:i', strtotime($linea['fecha_solicitud'])) ?></td>
            <td>
                <?php if ($linea['estado'] === 'Verificado' && $linea['contrato_firmado']): ?>
                    <form method="POST" style="display:inline;" onsubmit="return confirm('¿Aprobar esta solicitud?');">
                        <input type="hidden" name="id_solicitud" value="<?= $linea['id_solicitud'] ?>">
                        <button type="submit" name="accion" value="aprobar" class="btn-accion btn-aprobar">Aprobar</button>
                    </form>
                    <form method="POST" style="display:inline;" onsubmit="return confirm('¿Rechazar esta solicitud?');">
                        <input type="hidden" name="id_solicitud" value="<?= $linea['id_solicitud'] ?>">
                        <button type="submit" name="accion" value="rechazar" class="btn-accion btn-rechazar">Rechazar</button>
                    </form>
                <?php elseif ($linea['estado'] === 'Verificado' && !$linea['contrato_firmado']): ?>
                    <span class="txt-falta">Falta firmar contrato</span>
                <?php else: ?>
                    <span class="text-muted small">—</span>
                <?php endif; ?>
            </td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<a href="mi_perfil.php" class="volver">← Volver al panel</a>

</body>
</html>