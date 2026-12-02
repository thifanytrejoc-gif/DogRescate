<?php
session_start();
require_once 'modelo/conexion.php';

if (isset($_GET['eliminar']) && isset($_SESSION['rol']) && $_SESSION['rol'] === 'admin') {
    $id = (int)$_GET['eliminar'];


    $stmt = mysqli_prepare($enlace, "SELECT archivo_perro FROM mascotas WHERE id_mascota = ?");
    mysqli_stmt_bind_param($stmt, "i", $id);
    mysqli_stmt_execute($stmt);
    $resultado = mysqli_stmt_get_result($stmt);
    $fila = mysqli_fetch_assoc($resultado);

    if ($fila) {
        if (strpos($fila['archivo_perro'], 'http') !== 0 && file_exists($fila['archivo_perro'])) {
            unlink($fila['archivo_perro']);
        }

        $stmt2 = mysqli_prepare($enlace, "DELETE FROM mascotas WHERE id_mascota = ?");
        mysqli_stmt_bind_param($stmt2, "i", $id);
        mysqli_stmt_execute($stmt2);
    }

    header("Location: perros.php");
    exit();
}

$titulo = "Perros en adopción";
include 'modelo/header.php';

$resultado_mascotas = mysqli_query($enlace, "SELECT * FROM mascotas WHERE estado = 'Disponible' ORDER BY id_mascota DESC");
?>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><?php echo $titulo; ?></title>

    <link rel="stylesheet" href="styles.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <script>
        (function() {
            if (!window.chatbase || window.chatbase("getState") !== "initialized") {
                window.chatbase = (...arguments) => {
                    if (!window.chatbase.q) {
                        window.chatbase.q = []
                    }
                    window.chatbase.q.push(arguments)
                };
                window.chatbase = new Proxy(window.chatbase, {
                    get(target, prop) {
                        if (prop === "q") {
                            return target.q
                        }
                        return (...args) => target(prop, ...args)
                    }
                })
            }
            const onLoad = function() {
                const script = document.createElement("script");
                script.src = "https://www.chatbase.co/embed.min.js";
                script.id = "OmKIof1Sh7hX9EL3LSyn8";
                script.domain = "www.chatbase.co";
                document.body.appendChild(script)
            };
            if (document.readyState === "complete") {
                onLoad()
            } else {
                window.addEventListener("load", onLoad)
            }
        })();
    </script>
    <style>

        .btn-delete {
            position: absolute;
            top: 10px;
            right: 10px;
            background: rgba(233, 64, 87, 0.9);
            color: white;
            border: none;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            cursor: pointer;
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
        }
        .btn-delete:hover { background: #ff0000; transform: scale(1.1); }
        .dog-card { position: relative; } 
    </style>
</head>

<body style="background-color:black">

    <section id="perros" class="section section--dark">
        <div class="section__label">ADOPCIONES</div>
        <h2 class="section__title">Conócelos. Elige a tu compañero.</h2>
        <p class="section__desc">Cada uno tiene su historia y una personalidad única.</p>

        <div class="dogs-grid">

            <?php while ($perro = mysqli_fetch_assoc($resultado_mascotas)): ?>
            <article class="dog-card">

                <?php if (isset($_SESSION['rol']) && $_SESSION['rol'] === 'admin'): ?>
                <a href="perros.php?eliminar=<?php echo $perro['id_mascota']; ?>" class="btn-delete" title="Eliminar registro"
                   onclick="return confirm('¿Seguro que quieres eliminar a <?php echo htmlspecialchars($perro['nombre_perro']); ?>?');">
                    <i class="fas fa-times"></i>
                </a>
                <?php endif; ?>

                <div class="dog-card__img">
                    <img src="<?php echo htmlspecialchars($perro['archivo_perro']); ?>"
                         alt="<?php echo htmlspecialchars($perro['nombre_perro']); ?>"
                         style="object-fit: cover; height: 250px; width: 100%;">
                    <div class="dog-card__badges">
                        <span class="badge badge--size"><?php echo strtoupper($perro['tamano_perro']); ?></span>
                        <span class="badge badge--ok">DISPONIBLE</span>
                    </div>
                </div>

                <div class="dog-card__body">
                    <div class="dog-card__top">
                        <span class="dog-card__name"><?php echo htmlspecialchars($perro['nombre_perro']); ?></span>
                        <span class="dog-card__age"><?php echo $perro['edad_perro']; ?> años</span>
                    </div>
                    <p class="dog-card__desc">
                        <strong><?php echo htmlspecialchars($perro['raza_perro']); ?>:</strong>
                        <?php echo htmlspecialchars($perro['historia_perro']); ?>
                    </p>
                    <a href="<?php echo isset($_SESSION['usuario']) ? 'proceso_adopcion.php?perro=' . $perro['id_mascota'] : 'login.php'; ?>"
                       class="btn btn--outline" style="width:100%;justify-content:center;display:flex;">
                        🐾 <?php echo isset($_SESSION['usuario']) ? 'Adoptar a ' . htmlspecialchars($perro['nombre_perro']) : 'Inicia sesión para adoptar'; ?>
                    </a>
                </div>
            </article>
            <?php endwhile; ?>

        </div>

    </section>
    <!-- ═══════════════════════════════════════
     MODAL ADOPCIÓN
═══════════════════════════════════════ -->


    <script>
        function openModal(name) {
            document.getElementById('modal-dog-name').textContent = name;
            document.getElementById('modal-dog-name-2').textContent = name;
            document.getElementById('adoptModal').classList.add('open');
            document.body.style.overflow = 'hidden';
        }

        function closeModal() {
            document.getElementById('adoptModal').classList.remove('open');
            document.body.style.overflow = '';
        }
        document.getElementById('adoptModal').addEventListener('click', function(e) {
            if (e.target === this) closeModal();
        });
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') closeModal();
        });

        function submitForm() {
            const nombre = document.getElementById('f-nombre').value.trim();
            if (!nombre) {
                alert('Por favor ingresa tu nombre.');
                return;
            }
            alert('¡Gracias ' + nombre + '! Hemos recibido tu solicitud. Te contactaremos en las próximas 48 horas. 🐾');
            closeModal();
        }


        function toggleFav(event, btn) {
            event.stopPropagation();
            btn.classList.toggle('active');
        }

        const sections = ['inicio', 'perros', 'contacto'];
        const navLinks = document.querySelectorAll('.navbar__links a');
        window.addEventListener('scroll', () => {
            let current = '';
            sections.forEach(id => {
                const el = document.getElementById(id);
                if (el && window.scrollY >= el.offsetTop - 100) current = id;
            });
            navLinks.forEach(a => {
                a.style.color = a.getAttribute('href') === '#' + current ?
                    'var(--color-white)' :
                    'rgba(255,255,255,0.65)';
            });
        });
    </script>

    <!-- ═══════════════════════════════════════
     PIE DE PÁGINA
═══════════════════════════════════════ -->
    <?php include 'modelo/footer.php'; ?>

</body>

</html>