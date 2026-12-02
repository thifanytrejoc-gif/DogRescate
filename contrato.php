<?php
session_start();

if (!isset($_SESSION['usuario']) || !isset($_SESSION['id_usuario'])) {
    header("Location: login.php");
    exit();
}

require_once 'modelo/conexion.php';

$id_usuario = $_SESSION['id_usuario'];

$stmt = mysqli_prepare($enlace, "
    SELECT s.id_solicitud, s.contrato_firmado, u.nombre_completo, m.nombre_perro
    FROM solicitudes_adopcion s
    JOIN usuarios u ON s.id_usuario = u.id_usuario
    JOIN mascotas m ON s.id_mascota = m.id_mascota
    WHERE s.id_usuario = ? AND s.estado = 'Verificado'
    ORDER BY s.fecha_solicitud DESC
    LIMIT 1
");
mysqli_stmt_bind_param($stmt, "i", $id_usuario);
mysqli_stmt_execute($stmt);
$resultado = mysqli_stmt_get_result($stmt);
$solicitud = mysqli_fetch_assoc($resultado);

if (!$solicitud) {
    header("Location: mi_perfil.php");
    exit();
}

if ($solicitud['contrato_firmado']) {
    header("Location: finalizar_adopcion.php");
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Contrato de Adopción</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:#f4f4f4;
    padding:40px 20px;
}

.contract-card{
    background:white;
    max-width:800px;
    margin:auto;
    padding:40px;
    border-radius:15px;
    box-shadow:0 0 20px rgba(0,0,0,.15);
}

h2{
    text-align:center;
    color:#f27121;
    margin-bottom:20px;
}

.contract-text{
    height:300px;
    overflow-y:auto;
    border:1px solid #ddd;
    padding:20px;
    border-radius:10px;
    margin-bottom:20px;
    line-height:1.8;
}

.signature-box{
    text-align:center;
    border:2px dashed #ccc;
    border-radius:10px;
    padding:20px;
    margin-bottom:20px;
}

.signature-icon{
    width:120px;
    height:120px;
    margin:auto;
    background:#eee;
    border-radius:10px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:50px;
}

.btn{
    width:100%;
    padding:15px;
    border:none;
    border-radius:30px;
    cursor:pointer;
    font-size:16px;
    font-weight:bold;
    margin-top:10px;
}

.btn:disabled{
    opacity:.6;
    cursor:not-allowed;
}

.btn-volver{
    background:#6c757d;
    color:white;
}

.btn-volver:hover{
    background:#555;
}

.btn-siguiente{
    background:#28a745;
    color:white;
}

.btn-siguiente:hover{
    background:#218838;
}

#resultado_firma{
    text-align:center;
    font-size:0.9rem;
    margin-top:10px;
}

</style>
</head>

<body>

<div class="contract-card">

<h2>ACTA DE ADOPCIÓN</h2>

<p style="margin-bottom:15px;">
Yo, <strong><?php echo htmlspecialchars($solicitud['nombre_completo']); ?></strong>,
acepto adoptar a <strong><?php echo htmlspecialchars($solicitud['nombre_perro']); ?></strong>
bajo los siguientes términos:
</p>

<div class="contract-text">

<strong>CLÁUSULA PRIMERA:</strong>
El adoptante se compromete a brindar alimentación,
refugio y atención veterinaria a la mascota adoptada.

<br><br>

<strong>CLÁUSULA SEGUNDA:</strong>
Queda terminantemente prohibido el abandono,
venta o cesión de la mascota a terceros.

<br><br>

<strong>CLÁUSULA TERCERA:</strong>
El refugio se reserva el derecho de realizar visitas
de seguimiento aleatorias.

<br><br>

<strong>CLÁUSULA CUARTA:</strong>
El adoptante acepta que su identidad ha sido
verificada mediante sistemas biométricos de
reconocimiento facial.

<br><br>

<strong>CLÁUSULA QUINTA:</strong>
La mascota deberá recibir atención veterinaria
cuando sea necesario.

<br><br>

<strong>CLÁUSULA SEXTA:</strong>
El refugio podrá solicitar información sobre
el estado de la mascota.

</div>

<div class="signature-box">

<h3>FIRMA BIOMÉTRICA REGISTRADA</h3>

<div class="signature-icon">
👤
</div>

<p style="margin-top:15px;">
Identidad validada mediante reconocimiento facial
</p>

</div>

<button class="btn btn-volver" onclick="history.back()">
← VOLVER
</button>

<button class="btn btn-siguiente" id="btnFirmar" onclick="firmarContrato()">
FIRMAR Y ENVIAR
</button>

<div id="resultado_firma"></div>

</div>

<script>

const idSolicitud = <?php echo (int)$solicitud['id_solicitud']; ?>;

async function firmarContrato(){
    const btn = document.getElementById('btnFirmar');
    const resultadoDiv = document.getElementById('resultado_firma');

    btn.disabled = true;
    btn.innerText = 'PROCESANDO...';
    resultadoDiv.innerHTML = '';

    try {
        const resp = await fetch('modelo/firmar_contrato.php', { method: 'POST' });
        const data = await resp.json();

        if (resp.ok && data.ok) {
            resultadoDiv.innerHTML = '<p style="color:#28a745; font-weight:bold;">Contrato firmado correctamente. Redirigiendo...</p>';
            setTimeout(() => { window.location.href = 'finalizar_adopcion.php'; }, 1500);
        } else {
            resultadoDiv.innerHTML = `<p style="color:#dc3545;">${data.error || 'No se pudo firmar el contrato.'}</p>`;
            btn.disabled = false;
            btn.innerText = 'FIRMAR Y ENVIAR';
        }
    } catch (e) {
        console.error(e);
        resultadoDiv.innerHTML = '<p style="color:#dc3545;">Error de conexión. Intenta de nuevo.</p>';
        btn.disabled = false;
        btn.innerText = 'FIRMAR Y ENVIAR';
    }
}

</script>

</body>
</html>