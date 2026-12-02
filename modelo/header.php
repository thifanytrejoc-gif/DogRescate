<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dog Rescate — Albergue & Adopción · Lima, Perú</title>
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
  
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="styles.css">

  <style>
    .hero__image .carousel-item img { height: 800px; object-fit: cover; }
    @media (max-width: 768px) { .hero__image .carousel-item img { height: 350px; } }
    
    .user-pill {
        background: rgba(255, 255, 255, 0.1);
        padding: 5px 15px;
        border-radius: 20px;
        color: var(--color-white);
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .btn-logout {
        color: #ff4d4d;
        text-decoration: none;
        font-size: 12px;
        text-transform: uppercase;
        font-weight: bold;
    }
    .btn-logout:hover { color: #ff8080; }
  </style>
</head>
<body>

<nav class="navbar" role="navigation" aria-label="Menú principal">
  <a href="index.php" class="navbar__logo">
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
   

    <?php if(isset($_SESSION['usuario'])): ?>
        <li><a href="mi_perfil.php" style="color: var(--color-primary); font-weight: 600;">Mi Perfil</a></li>
        <li class="nav-item">
            <span class="user-name" style="color: #ccc; margin-left: 10px;">
                | <?php echo htmlspecialchars($_SESSION['usuario']); ?>
            </span>
        </li>
        <li><a href="modelo/cerrar_sesion.php" style="color: #ff4d4d; font-size: 0.8rem;">(Salir)</a></li>
    <?php endif; ?>
</ul>

<div class="navbar__actions">
    <?php if(!isset($_SESSION['usuario'])): ?>
        <a href="login.php" class="btn btn--primary">Login</a>
    <?php endif; ?>
</div>
</nav>

