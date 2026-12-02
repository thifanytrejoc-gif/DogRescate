<?php
$titulo = "Nosotros";
?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $titulo; ?></title>
    <link rel="stylesheet" href="styles.css">
</head>

<body>
    <header>
        <nav class="navbar" role="navigation" aria-label="Menú principal">
    <a href="#inicio" class="navbar__logo" aria-label="Dog Rescate - Inicio">
        <div class="navbar__logo-icon">🐾</div>
        <div>
        <span class="navbar__logo-name">Dog Rescate</span>
        <span class="navbar__logo-sub">Albergue · Adopción</span>
        </div>
    </a>

    <ul class="navbar__links">
    <li><a href="index.php">Inicio</a></li>
    <li><a href="perros.php">Perros</a></li>
    <li><a href="nosotros.php">Nosotros</a></li>
    <li><a href="contacto.php">Contacto</a></li>

    </ul>

    <a href="perros.php" class="btn btn--primary">Adoptar ahora</a>
    </nav>
        
    </header>
    <main>

    <section class="hero hero--nosotros">

    <div class="hero__content">

        <span class="hero__badge">CONÓCENOS</span>

        <h1 class="hero__title">
            Más que un albergue,<br>
            construimos <span>hogares</span><br>
            para toda la vida.
        </h1>

        <p class="hero__desc">
            En Dog Rescate trabajamos para brindar una segunda oportunidad a perros en situación de abandono.
            A través de nuestra plataforma digital facilitamos la adopción responsable,
            conectando mascotas rescatadas con familias comprometidas mediante un proceso seguro,
            transparente y organizado.
        </p>

    </div>

    <div class="hero__image">
        <img src="img/SobreNosotros.jpg" alt="Dog Rescate">
    </div>

</section>

<section class="section section--light">

    <div class="sobre-grid">

        <div class="sobre-texto">

    <div class="section__label">
        CONOCE MÁS SOBRE NOSOTROS
    </div>

    <h2 class="section__title">
        Transformando vidas,<br>
        una adopción a la vez.
    </h2>

    <p class="section__desc">
        Dog Rescate conecta perros rescatados con familias responsables mediante un proceso seguro,
        transparente e innovador. Nuestro compromiso es brindar una segunda oportunidad a mascotas
        en situación de abandono, promoviendo el bienestar animal y la adopción responsable.
        Además, incorporamos tecnología de validación facial para ofrecer mayor seguridad y confianza
        durante todo el proceso de adopción.
    </p>

    <img
        src="img/nosotros-equipo.jpg"
        alt="Perros rescatados"
        class="sobre-imagen-principal">
</div>
        <div class="sobre-info">

            <div class="why-card about-card">

    <img src="img/mision.jpg" alt="Misión">

    <div class="about-card-content">
        <h3>🎯 Misión</h3>

         <p>
            Brindar una segunda oportunidad a perros en situación de abandono mediante su rescate,
            cuidado y adopción responsable. Trabajamos para conectar cada mascota con familias
            comprometidas, promoviendo el bienestar animal y una convivencia responsable.
        </p>
    </div>

</div>

<div class="why-card about-card">

    <img src="img/vision.jpg" alt="Visión">

    <div class="about-card-content">
        <h3>👁️ Visión</h3>

         <p>
            Ser la plataforma líder en adopción responsable de mascotas en el Perú, reconocida por
            integrar tecnología innovadora y procesos seguros que faciliten la adopción y ayuden a
            reducir el abandono animal.
        </p>
    </div>

</div>

<div class="why-card about-card">

    <img src="img/impacto.jpg" alt="Impacto">

    <div class="about-card-content">

        <h3>🐾 Nuestro Impacto</h3>

        <p>
            Cada adopción representa una nueva oportunidad para un perro y una experiencia
            transformadora para una familia. Gracias al apoyo de nuestra comunidad, seguimos
            generando cambios positivos en la vida de cientos de mascotas.
        </p>

        <div class="impacto-stats">

            <div class="impacto-item">
                <strong>100+</strong>
                <span>Rescates</span>
            </div>

            <div class="impacto-item">
                <strong>80+</strong>
                <span>Adopciones</span>
            </div>

            <div class="impacto-item">
                <strong>200+</strong>
                <span>Usuarios</span>
            </div>

        </div>

    </div>

</div>

</section>


<section class="section adoptantes">

    <span class="section__label">
        HISTORIAS REALES
    </span>

    <h2 class="section__title">
        Familias que cambiaron una vida para siempre
    </h2>

    <p class="section__intro">
        Cada adopción es una nueva oportunidad para un perro que esperaba una familia.
        Estas son algunas historias de personas que decidieron abrir su corazón y hoy no imaginan su vida sin su mejor amigo.
    </p>

    <div class="why-grid">

        <div class="why-card">
            <img src="img/adoptante1.jpg" alt="María y Toby" class="nosotros-img">

            <h3>María y Toby</h3>

            <p>
                Toby llegó a nuestra vida cuando buscábamos un compañero de aventuras.
                Desde el primer día llenó cada rincón de nuestro hogar con energía, cariño y momentos inolvidables.
                Hoy no imaginamos nuestras caminatas, viajes y tardes en familia sin él.
                Adoptarlo fue una decisión que transformó nuestra vida para siempre.
            </p>
        </div>

        <div class="why-card">
            <img src="img/adoptante2.jpg" alt="Familia Mendoza y Max" class="nosotros-img">

            <h3>Familia Mendoza y Max</h3>

            <p>
                Max pasó de vivir en las calles a convertirse en un miembro querido de nuestra familia.
                Al principio necesitó tiempo para confiar, pero poco a poco descubrió que tenía un hogar donde siempre sería amado.
                Su alegría, ternura y ganas de jugar nos recuerdan cada día el poder de una segunda oportunidad.
            </p>
        </div>

        <div class="why-card">
            <img src="img/adoptante3.jpg" alt="Javier y Rocky" class="nosotros-img">

            <h3>Javier y Rocky</h3>

            <p>
                Rocky llegó a nuestra vida cuando más lo necesitábamos.
                Al principio era tímido y desconfiado, pero con paciencia y cariño se convirtió en el compañero más alegre de la familia.
                Hoy cada paseo, cada juego y cada momento a su lado nos recuerda que adoptar fue una de las mejores decisiones que hemos tomado.
            </p>
        </div>

        <div class="why-card">
            <img src="img/adoptante4.jpg" alt="Familia Gómez y Thor" class="nosotros-img">

            <h3>Familia Gómez y Thor</h3>

            <p>
                Thor encontró un hogar lleno de amor y nosotros encontramos un amigo incondicional.
                Su nobleza y entusiasmo conquistaron a toda la familia desde el primer momento.
                Cada día nos recibe con la misma felicidad y nos demuestra que adoptar cambia vidas, tanto para ellos como para nosotros.
            </p>
        </div>

        <div class="why-card">
            <img src="img/adoptante5.jpg" alt="Andrea y Luna" class="nosotros-img">

            <h3>Andrea y Luna</h3>

            <p>
                Luna llegó a nuestra familia en un momento muy especial y rápidamente se ganó el corazón de todos.
                Con su dulzura y personalidad juguetona se convirtió en la compañera inseparable de nuestros hijos.
                Hoy es parte de cada celebración, paseo y recuerdo importante que compartimos juntos.
            </p>
        </div>

        <div class="why-card">
            <img src="img/adoptante6.jpg" alt="José y Bruno" class="nosotros-img">

            <h3>José y Bruno</h3>

            <p>
                Bruno nos enseñó el verdadero significado de la lealtad y el amor incondicional.
                Lo que comenzó como una oportunidad para darle un hogar terminó convirtiéndose en una experiencia que cambió nuestras vidas.
                Su compañía constante y su cariño nos recuerdan cada día lo valioso que es adoptar.
            </p>
        </div>

    </div>

</section>


<section class="valores-proceso">

    <div class="columna-valores">

        <span class="section__label">
            Nuestros valores
        </span>

        <h2 class="section__title">
            Lo que nos inspira cada día
        </h2>

        <div class="valor-card">
            <h3>❤️ Compromiso</h3>
            <p>
                Trabajamos para garantizar el bienestar
                de cada mascota antes, durante y después
                de la adopción.
            </p>
        </div>

        <div class="valor-card">
            <h3>🤝 Responsabilidad</h3>
            <p>
                Promovemos adopciones conscientes para
                asegurar hogares seguros y permanentes.
            </p>
        </div>

        <div class="valor-card">
            <h3>💡 Innovación</h3>
            <p>
                Utilizamos tecnología inteligente para
                mejorar la experiencia de adopción.
            </p>
        </div>

    </div>

    <div class="columna-proceso">

        <span class="section__label">
            ¿Qué nos hace diferentes?
        </span>

        <h2 class="section__title">
            Adopción inteligente y segura
        </h2>

        <div class="timeline">

    <div class="timeline-item">
        <div class="timeline-circle">1</div>
        <h4>Registro seguro</h4>
        <p>Los usuarios crean una cuenta validada.</p>
        <img src="img/registro.jpg">
    </div>

    <div class="timeline-item">
        <div class="timeline-circle">2</div>
        <h4>Reconocimiento facial</h4>
        <p>Validamos identidad para mayor seguridad.</p>
        <img src="img/facial.jpg">
    </div>

    <div class="timeline-item">
        <div class="timeline-circle">3</div>
        <h4>Solicitud inteligente</h4>
        <p>Analizamos compatibilidad con la mascota.</p>
        <img src="img/solicitud.jpg">
    </div>

    <div class="timeline-item">
        <div class="timeline-circle">4</div>
        <h4>Seguimiento</h4>
        <p>Monitoreamos el bienestar tras la adopción.</p>
        <img src="img/seguimiento.jpg">
    </div>

</section>


<section class="cta-banner">
    <h2>Juntos podemos cambiar una vida</h2>

    <p>
        Cada adopción representa una nueva oportunidad para una mascota
        y una experiencia inolvidable para una familia.
    </p>

    <a href="perros.php" class="btn btn--primary btn--lg">
        Ver mascotas en adopción
    </a>
</section>
        

    </main>

    <footer class="footer" role="contentinfo">
  <div class="footer__top">

    <!-- Marca -->
    <div class="footer__brand">
      <div class="navbar__logo" style="gap:10px;display:flex;align-items:center;">
        <div class="navbar__logo-icon">🐾</div>
        <span class="navbar__logo-name" style="font-size:16px;">Dog Rescate</span>
      </div>
      <p>Albergue dedicado al rescate y adopción responsable de perros en Lima, Perú. Desde 2014 transformando vidas.</p>
      <div class="footer__socials">
        <a href="#" class="footer__social-btn" aria-label="Instagram">📷</a>
        <a href="#" class="footer__social-btn" aria-label="Facebook">👥</a>
        <a href="#" class="footer__social-btn" aria-label="WhatsApp">💬</a>
        <a href="#" class="footer__social-btn" aria-label="TikTok">🎵</a>
      </div>
    </div>

    <!-- Navegación -->
    <div class="footer__col">
      <div class="footer__col-title">Navegación</div>
      <ul>
      <li><a href="index.php">Inicio</a></li>
      <li><a href="perros.php">Perros</a></li>
      <li><a href="contacto.php">Contacto</a></li>
      <li><a href="nosotros.php">Nosotros</a></li>
      </ul>
    </div>

    <!-- Adopción -->
    <div class="footer__col">
      <div class="footer__col-title">Adopción</div>
      <ul>
      <li><a href="index.php">Inicio</a></li>
      <li><a href="perros.php">Perros</a></li>
      <li><a href="contacto.php">Contacto</a></li>
      </ul>
    </div>

    <!-- Contacto -->
    <div class="footer__col">
      <div class="footer__col-title">Contacto</div>
      <ul>
        <li><a href="tel:+51987654321">+51 987 654 321</a></li>
        <li><a href="mailto:hola@dogrescate.org">hola@dogrescate.org</a></li>
        <li><a href="#contacto">Miraflores, Lima</a></li>
        <li><a href="#contacto">Ver mapa</a></li>
      </ul>
    </div>

  </div>

  <div class="footer__bottom">
    <p>© 2024 Dog Rescate · Hecho con ❤️ para los que todavía esperan un hogar.</p>
    <p>
      <a href="#">Política de privacidad</a> &nbsp;·&nbsp;
      <a href="#">Términos de uso</a>
    </p>
  </div>
</footer>
</body>
</html>