<?php
session_start();

if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit();
}

require_once 'modelo/conexion.php';

$titulo = "Solicitud de Adopción — Dog Rescate";

$id_mascota_url = isset($_GET['perro']) ? (int)$_GET['perro'] : 0;


$lista_mascotas = mysqli_query($enlace, "SELECT id_mascota, nombre_perro FROM mascotas WHERE estado = 'Disponible'");

include 'modelo/header.php'; 
?>

<style>
    body {
        background-color: #f8f9fa; 
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .form-card {
        background: #fff;
        width: 100%;
        max-width: 500px;
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        margin: 100px auto 40px; 
    }

    .form-card img.avatar {
        width: 80px;
        display: block;
        margin: 0 auto 10px;
    }

    .form-card h2 {
        text-align: center;
        font-size: 1.8rem;
        color: #333;
        text-transform: uppercase;
        margin-bottom: 20px;
    }

    .input-div {
        position: relative;
        display: grid;
        grid-template-columns: 7% 93%;
        margin: 25px 0;
        padding: 5px 0;
        border-bottom: 2px solid #d9d9d9;
    }

    .input-div.focus { border-bottom: 2px solid #f27121; }
    .input-div .i { color: #d9d9d9; display: flex; justify-content: center; align-items: center; }
    .input-div.focus .i i { color: #f27121; }
    .input-div > div { position: relative; height: 45px; }

    .input-div > div h5 {
        position: absolute;
        left: 10px;
        top: 50%;
        transform: translateY(-50%);
        color: #999;
        font-size: 16px;
        transition: .3s;
        margin: 0;
    }

    .input-div.focus > div h5 {
        top: -5px;
        font-size: 13px;
        color: #f27121;
    }

    .input {
        position: absolute;
        width: 100%;
        height: 100%;
        top: 0;
        left: 0;
        border: none;
        outline: none;
        background: none;
        padding: 0.5rem 0.7rem;
        font-size: 1.1rem;
        color: #555;
    }

    .btn-custom {
        display: block;
        width: 100%;
        height: 50px;
        border-radius: 25px;
        outline: none;
        border: none;
        background-image: linear-gradient(to right, #f27121, #e94057, #f27121);
        background-size: 200%;
        font-size: 1.2rem;
        color: #fff;
        text-transform: uppercase;
        margin: 1.5rem 0;
        cursor: pointer;
        transition: .5s;
    }

    .btn-custom:hover { background-position: right; }

    .ia-check {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.85rem;
        color: #666;
        margin-top: 20px;
    }
</style>

<div class="container">
    <div class="form-card">
        <form action="modelo/guardar_solicitud.php" method="POST">
            <img src="img/avatarnaranja.svg" class="avatar">
            <p class="text-center text-muted" style="font-size: 0.9rem; margin-bottom: 5px;">
                Usuario: <b><?php echo htmlspecialchars($_SESSION['usuario']); ?></b>
            </p>
            <h2>Solicitud</h2>
            
            <div class="input-div one">
                <div class="i"><i class="fas fa-dog"></i></div>
                <div>
                    <h5>¿A quién adoptas?</h5>
                    <select name="mascota" class="input" style="padding-top: 15px;" required>
                        <option value=""></option>
                        <?php while ($m = mysqli_fetch_assoc($lista_mascotas)): ?>
                            <option value="<?php echo $m['id_mascota']; ?>" <?php if ($id_mascota_url == $m['id_mascota']) echo "selected"; ?>>
                                <?php echo htmlspecialchars($m['nombre_perro']); ?>
                            </option>
                        <?php endwhile; ?>
                    </select>
                </div>
            </div>

            <div class="input-div one">
                <div class="i"><i class="fas fa-home"></i></div>
                <div>
                    <h5>Tipo de Vivienda</h5>
                    <select name="vivienda" class="input" style="padding-top: 15px;" required>
                        <option value=""></option>
                        <option value="Casa">Casa</option>
                        <option value="Departamento">Departamento</option>
                    </select>
                </div>
            </div>

            <div class="input-div one">
                <div class="i"><i class="fas fa-clock"></i></div>
                <div>
                    <h5>Horas solo al día</h5>
                    <input type="number" name="horas_solo" class="input" required min="0" max="24">
                </div>
            </div>

            <div class="ia-check">
                <input type="checkbox" id="facial" required>
                <label for="facial">Confirmar identidad con <b>Reconocimiento Facial</b></label>
            </div>

            <input type="submit" class="btn-custom" value="Continuar al Escaneo">
            
            <div class="text-center">
                <a href="perros.php" style="color: #999; text-decoration: none; font-size: 0.9rem;">← Volver al Catálogo</a>
            </div>
        </form>
    </div>
</div>

<script src="js/fontawesome.js"></script>
<script>
    const inputs = document.querySelectorAll(".input");

    function addcl(){
        let parent = this.parentNode.parentNode;
        parent.classList.add("focus");
    }

    function remcl(){
        let parent = this.parentNode.parentNode;
        if(this.value == ""){
            parent.classList.remove("focus");
        }
    }

    inputs.forEach(input => {
        input.addEventListener("focus", addcl);
        input.addEventListener("blur", remcl);
        
        if(input.value !== ""){
            input.parentNode.parentNode.classList.add("focus");
        }
    });
</script>

<?php include 'modelo/footer.php'; ?>