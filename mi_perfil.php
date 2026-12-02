<?php
include 'modelo/validar_sesion.php';
require_once 'modelo/conexion.php';

$es_admin = isset($_SESSION['rol']) && $_SESSION['rol'] === 'admin';
$solicitud = null;

if (!$es_admin) {

    $stmt = mysqli_prepare($enlace, "
        SELECT s.id_solicitud, s.estado, s.identidad_verificada, s.contrato_firmado, s.fecha_solicitud, m.nombre_perro
        FROM solicitudes_adopcion s
        JOIN mascotas m ON s.id_mascota = m.id_mascota
        WHERE s.id_usuario = ?
        ORDER BY s.fecha_solicitud DESC
        LIMIT 1
    ");
    mysqli_stmt_bind_param($stmt, "i", $_SESSION['id_usuario']);
    mysqli_stmt_execute($stmt);
    $resultado = mysqli_stmt_get_result($stmt);
    $solicitud = mysqli_fetch_assoc($resultado);
}

include 'modelo/header.php';
?>

<style>
    :root { --color-primary: #f27121; }
    .perfil-wrapper { background-color: #f0f2f5; min-height: 100vh; display: flex; justify-content: center; align-items: center; padding-top: 100px; padding-bottom: 50px; }
    .status-card { background: #fff; width: 90%; max-width: 780px; padding: 40px; border-radius: 25px; box-shadow: 0 10px 40px rgba(0,0,0,0.08); }
    .pet-header { background: #fff3e0; display: flex; align-items: center; padding: 20px; border-radius: 20px; margin: 20px 0 30px 0; position: relative; }
    .pet-avatar { width: 80px; height: 80px; background: #fff; border-radius: 50%; border: 3px solid var(--color-primary); display: flex; align-items: center; justify-content: center; margin-right: 20px; color: var(--color-primary); font-weight: bold; flex-shrink: 0; }
    .badge-process { position: absolute; right: 20px; background: #ffc107; color: #000; font-size: 0.75rem; font-weight: 700; padding: 6px 14px; border-radius: 12px; }
    .badge-aprobado { background: #28a745; color: #fff; }
    .badge-rechazado { background: #dc3545; color: #fff; }

    /* Stepper horizontal */
    .timeline { list-style: none; padding: 30px 10px 0; margin: 0; position: relative; display: flex; align-items: flex-start; }
    .timeline::before { content: ""; position: absolute; top: 14px; left: 0; right: 0; height: 2px; background: #eee; z-index: 1; }
    .timeline-item { flex: 1; position: relative; z-index: 2; text-align: center; padding: 0 8px; }
    .timeline-item::before { content: ""; display: block; width: 20px; height: 20px; margin: 0 auto 14px; border-radius: 50%; background: #ddd; border: 4px solid #f0f2f5; box-shadow: 0 0 0 2px #ddd; }
    .timeline-item.done::before { background: #28a745; box-shadow: 0 0 0 2px #28a745; }
    .timeline-item.current::before { background: var(--color-primary); box-shadow: 0 0 10px var(--color-primary); }
    .timeline-item h6 { font-size: 0.82rem; line-height: 1.25; min-height: 34px; }
    .timeline-item small { font-size: 0.72rem; line-height: 1.4; display: block; }
    .timeline-item .btn-orange { margin-top: 10px; padding: 8px 10px; font-size: 0.72rem; border-radius: 10px; }

    @media (max-width: 640px) {
        .timeline { flex-direction: column; padding-top: 10px; }
        .timeline::before { top: 5px; bottom: 5px; left: 9px; right: auto; width: 2px; height: auto; }
        .timeline-item { text-align: left; padding-left: 45px; margin-bottom: 25px; }
        .timeline-item::before { position: absolute; left: 0; top: 5px; margin: 0; }
        .timeline-item h6 { min-height: 0; }
        .timeline-item .btn-orange { width: auto; display: inline-flex; }
    }

    .btn-orange { background: var(--color-primary); color: white; border: none; border-radius: 15px; padding: 14px; width: 100%; font-weight: 700; display: inline-flex; align-items: center; justify-content: center; text-decoration: none; transition: 0.3s; }
    .btn-orange:hover { background: #e65c00; color: white; transform: scale(1.02); }
</style>

<div class="perfil-wrapper">
    <div class="status-card">
        <h3 style="font-weight: 700; text-align: left;">
            Hola, <?php echo htmlspecialchars($_SESSION['usuario']); ?> 👋
        </h3>

        <?php if ($es_admin): ?>

            <p class="text-muted small">Tienes privilegios para editar el catálogo.</p>
            
            <div style="margin-top: 15px;">
                <a href="gestionar_usuarios.php" class="btn-orange">
                    <i class="fas fa-users mr-2"></i> &nbsp; GESTIONAR USUARIOS
                </a>
            </div>

            <div style="margin-top: 15px;">
                <a href="gestion_solicitudes.php" class="btn-orange">
                    <i class="fas fa-clipboard-list mr-2"></i> &nbsp; GESTIONAR SOLICITUDES
                </a>
            </div>

            <div style="margin: 40px 0;">
                <a href="registro_nuevamascota.php" class="btn-orange">
                    <i class="fas fa-plus-circle mr-2"></i> &nbsp; REGISTRAR NUEVA MASCOTA
                </a>
            </div>

            

        <?php elseif (!$solicitud): ?>

            <p class="text-muted" style="text-align: left; font-size: 0.95rem;">
                Aún no has iniciado ningún proceso de adopción.
            </p>
            <a href="perros.php" class="btn-orange mt-3">VER PERRITOS DISPONIBLES</a>

        <?php else: ?>

            <p class="text-muted" style="text-align: left; font-size: 0.95rem;">
                Este es el estado actual de tu proceso de adopción.
            </p>

            <div class="pet-header">
                <div class="pet-avatar">Mascota</div>
                <div class="text-left">
                    <h4 class="m-0" style="color: var(--color-primary); font-weight: 700;">
                        <?php echo htmlspecialchars($solicitud['nombre_perro']); ?>
                    </h4>
                    <small class="text-muted">ID de Solicitud: #AD-<?php echo str_pad($solicitud['id_solicitud'], 4, '0', STR_PAD_LEFT); ?></small>
                </div>
                <span class="badge-process
                    <?php if ($solicitud['estado'] === 'Aprobado') echo 'badge-aprobado';
                          elseif ($solicitud['estado'] === 'Rechazado') echo 'badge-rechazado'; ?>">
                    <?php echo strtoupper($solicitud['estado']); ?>
                </span>
            </div>

            <div class="timeline">
                <div class="timeline-item done">
                    <h6 class="m-0 font-weight-bold">Solicitud Enviada</h6>
                    <small class="text-muted">Tu formulario ha sido recibido el <?php echo date('d/m/Y', strtotime($solicitud['fecha_solicitud'])); ?>.</small>
                </div>

                <div class="timeline-item <?php echo $solicitud['identidad_verificada'] ? 'done' : 'current'; ?>">
                    <h6 class="m-0 font-weight-bold">Validación de Identidad IA</h6>
                    <?php if ($solicitud['identidad_verificada']): ?>
                        <small class="text-muted">Identidad verificada correctamente.</small>
                    <?php else: ?>
                        <small class="text-muted">Pendiente · Debes completar el escaneo facial.</small>
                        <a href="reconocimiento_facial.php" class="btn-orange mt-3">IR AL ESCANEO</a>
                    <?php endif; ?>
                </div>

                <div class="timeline-item
                    <?php if ($solicitud['contrato_firmado']) echo 'done';
                          elseif ($solicitud['identidad_verificada']) echo 'current'; ?>">
                    <h6 class="m-0 font-weight-bold">Contrato de Adopción</h6>
                    <?php if ($solicitud['contrato_firmado']): ?>
                        <small class="text-muted">Contrato firmado correctamente.</small>
                    <?php elseif ($solicitud['identidad_verificada']): ?>
                        <small class="text-muted">Pendiente · Debes leer y firmar el contrato.</small>
                        <a href="contrato.php" class="btn-orange mt-3">IR AL CONTRATO</a>
                    <?php else: ?>
                        <small class="text-muted">Se habilita después de validar tu identidad.</small>
                    <?php endif; ?>
                </div>

                <div class="timeline-item
                    <?php if ($solicitud['estado'] === 'Aprobado') echo 'done';
                          elseif ($solicitud['estado'] === 'Verificado' && $solicitud['contrato_firmado']) echo 'current'; ?>">
                    <h6 class="m-0 font-weight-bold">Revisión Final del Refugio</h6>
                    <?php if ($solicitud['estado'] === 'Aprobado'): ?>
                        <small class="text-muted">¡Felicidades! Tu adopción fue aprobada.</small>
                    <?php elseif ($solicitud['estado'] === 'Rechazado'): ?>
                        <small class="text-danger">Tu solicitud fue rechazada. Contáctanos para más información.</small>
                    <?php elseif ($solicitud['estado'] === 'Verificado' && $solicitud['contrato_firmado']): ?>
                        <small class="text-muted">Tu identidad y contrato ya fueron validados, en revisión por el equipo del refugio.</small>
                    <?php else: ?>
                        <small class="text-muted">Se habilita después de firmar el contrato.</small>
                    <?php endif; ?>
                </div>
            </div>

        <?php endif; ?>

        <button class="btn btn-outline-dark w-100 mt-4" style="border-radius: 15px; font-weight: 700; padding: 12px;">
            CONTACTAR CON SOPORTE
        </button>
    </div>
</div>

<?php include 'modelo/footer.php'; ?>