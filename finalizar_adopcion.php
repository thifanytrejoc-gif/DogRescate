<?php
session_start();

if (!isset($_SESSION['usuario']) || !isset($_SESSION['id_solicitud'])) {
    header("Location: login.php");
    exit();
}

require_once 'modelo/conexion.php';

$id_solicitud = (int)$_SESSION['id_solicitud'];
$id_usuario   = (int)$_SESSION['id_usuario'];

$stmt = "SELECT s.fecha_solicitud,
               s.fecha_contrato,
               s.estado,
               s.identidad_verificada,
               s.contrato_firmado,
               m.nombre_perro
        FROM solicitudes_adopcion s
        INNER JOIN mascotas m
            ON s.id_mascota = m.id_mascota
        WHERE s.id_solicitud = $id_solicitud
        AND s.id_usuario = $id_usuario";

$resultado = mysqli_query($enlace, $stmt);
$solicitud = mysqli_fetch_assoc($resultado);

if (!$solicitud || !$solicitud['identidad_verificada'] || !$solicitud['contrato_firmado']) {
    header("Location: mi_perfil.php");
    exit();
}

include 'modelo/header.php';
?>

<div class="container text-center" style="margin-top: 80px; margin-bottom: 80px;">
    <div class="card shadow-lg" style="border-radius: 20px; border: none; max-width: 700px; margin: 0 auto; overflow: hidden;">
        
        <div style="background: linear-gradient(to right, #f27121, #e94057); padding: 40px; color: white;">
            <div class="display-1 mb-3"></div>
            <h2 class="fw-bold">¡SOLICITUD ENVIADA!</h2>
      <p class="lead" style="color:white">Hola <strong><?php echo htmlspecialchars($_SESSION['usuario']); ?></strong>, tu identidad ha sido verificada y tu contrato firmado correctamente.</p>
        </div>

        <div class="card-body p-5">
            <h4 class="text-muted mb-4">Resumen de tu proceso:</h4>
            
            <div class="row text-start bg-light p-4 rounded-3 mb-4">
                <div class="col-6 mb-3">
                    <small class="text-uppercase text-muted d-block">Adoptante</small>
                    <strong><?php echo htmlspecialchars($_SESSION['usuario']); ?></strong>
                </div>
                <div class="col-6 mb-3">
                    <small class="text-uppercase text-muted d-block">Mascota elegida</small>
                    <strong style="color: #e94057;"><?php echo htmlspecialchars($solicitud['nombre_perro'] ?? 'No especificada'); ?></strong>
                </div>
                <div class="col-6 mb-3">
                    <small class="text-uppercase text-muted d-block">Fecha de trámite</small>
                    <strong><?php echo date('d/m/Y H:i', strtotime($solicitud['fecha_solicitud'])); ?></strong>
                </div>
                <div class="col-6 mb-3">
                    <small class="text-uppercase text-muted d-block">Estado de identidad</small>
                    <strong class="text-success text-uppercase">Verificada ✅</strong>
                </div>
                <div class="col-6">
                    <small class="text-uppercase text-muted d-block">Contrato</small>
                    <strong class="text-success text-uppercase">
                        Firmado ✅
                        <?php if ($solicitud['fecha_contrato']): ?>
                            <br><small class="text-muted text-lowercase fw-normal">
                                el <?php echo date('d/m/Y H:i', strtotime($solicitud['fecha_contrato'])); ?>
                            </small>
                        <?php endif; ?>
                    </strong>
                </div>
                <div class="col-6">
                    <small class="text-uppercase text-muted d-block">Estado de solicitud</small>
                    <strong class="text-uppercase"><?php echo htmlspecialchars($solicitud['estado']); ?></strong>
                </div>
            </div>

            <p class="text-muted">Hemos enviado los detalles a nuestro equipo de rescatistas. Te contactaremos en las próximas 48 horas para la visita domiciliaria.</p>
            
            <hr class="my-4">

            <a href="index.php" class="btn btn-dark px-5 py-3" style="border-radius: 30px; font-weight: bold;">
                VOLVER AL INICIO
            </a>
        </div>
    </div>
</div>

<?php 
include 'modelo/footer.php'; 
?>