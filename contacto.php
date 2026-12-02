<?php
$titulo = "Contacto";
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
</head>

<body>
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

  <a href="login.php" class="btn btn--primary">Login</a>
</nav>
<!-- ═══════════════════════════════════════
     CONTACTO
═══════════════════════════════════════ -->
<section id="contacto" class="section">
  <div class="section__label">Visítanos</div>
  <h2 class="section__title">Cómo llegar y contactarnos.</h2>
  <p style="font-size:15px;margin-bottom:52px;max-width:520px;">
    Te esperamos para conocer a nuestros perros en persona.
    Recomendamos agendar tu visita con anticipación.
  </p>

  <div class="contact-grid">

    <!-- Info de contacto -->
    <div>
      <div class="contact-info-row">
        <div class="contact-info-row__icon">📍</div>
        <div class="contact-info-row__text">
          <strong>Dirección</strong>
          <span>
            Av. de los Rescates 1234, Miraflores<br>
            Lima 15074, Perú
          </span>
        </div>
      </div>

      <div class="contact-info-row">
        <div class="contact-info-row__icon">🕐</div>
        <div class="contact-info-row__text">
          <strong>Horario de atención</strong>
          <span>
            Lunes a Viernes: 10:00 – 18:00<br>
            Sábados y Domingos: 09:00 – 17:00
          </span>
        </div>
      </div>

      <div class="contact-info-row">
        <div class="contact-info-row__icon">📞</div>
        <div class="contact-info-row__text">
          <strong>Teléfono / WhatsApp</strong>
          <a href="tel:+51987654321">+51 987 654 321</a>
        </div>
      </div>

      <div class="contact-info-row">
        <div class="contact-info-row__icon">📧</div>
        <div class="contact-info-row__text">
          <strong>Correo electrónico</strong>
          <a href="mailto:hola@dogrescate.org">hola@dogrescate.org</a>
        </div>
      </div>

      <div class="contact-info-row">
        <div class="contact-info-row__icon">📷</div>
        <div class="contact-info-row__text">
          <strong>Redes sociales</strong>
          <span>
            Instagram: <a href="#">@dogrescate</a><br>
            Facebook: <a href="#">/dogrescate</a>
          </span>
        </div>
      </div>
    </div>

    <!-- Mapa -->
    <div class="map-frame">
      <iframe
        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3901.4!2d-77.0310!3d-12.1199!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x9105c843c8d12e1b%3A0x66f58e48e5f60bed!2sMiraflores%2C+Lima!5e0!3m2!1ses!2spe!4v1700000000000!5m2!1ses!2spe"
        allowfullscreen=""
        loading="lazy"
        referrerpolicy="no-referrer-when-downgrade"
        title="Ubicación Dog Rescate en Miraflores, Lima"
        aria-label="Mapa de ubicación del albergue Dog Rescate">
      </iframe>
    </div>

  </div>
</section>
<!-- ═══════════════════════════════════════
     PIE DE PÁGINA
═══════════════════════════════════════ -->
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