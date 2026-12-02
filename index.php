<?php include 'modelo/header.php'; ?>

<section id="inicio">

  <div class="hero">
    <div class="hero__content">
      <span class="hero__badge">Albergue · Desde 2014</span>

      <h1 class="hero__title">
        Cada huella<br>merece un <em>hogar.</em>
      </h1>

      <p class="hero__desc">
        En Dog Rescate creemos que adoptar no es solo salvar una vida,
        es transformar la tuya. Conoce a los perros que esperan
        formar parte de tu familia.
      </p>

      <div class="hero__actions">
        <a href="perros.php" class="btn btn--primary btn--lg">
          Quiero adoptar
          <svg width="16" height="16" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 8h10M9 4l4 4-4 4"/></svg>
        </a>
        <a href="contacto.php" class="btn btn--outline btn--lg">Visítanos</a>
      </div>

      <div class="hero__stats">
        <div class="hero__stat">
          <strong>320+</strong>
          <small>Adopciones</small>
        </div>
        <div class="hero__stat">
          <strong>11</strong>
          <small>Años rescatando</small>
        </div>
        <div class="hero__stat">
          <strong>48</strong>
          <small>En el albergue</small>
        </div>
      </div>
    </div>

    <div class="hero__image">
      <div id="dogCarousel" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-inner">
          <div class="carousel-item active" data-bs-interval="3000">
            <img src="img/perro golden.jpg" class="d-block w-100" alt="Perro Golden">
          </div>
          <div class="carousel-item" data-bs-interval="3000">
            <img src="img/perro peruano.png" class="d-block w-100" alt="Perro Peruano">
          </div>
          <div class="carousel-item" data-bs-interval="3000">
            <img src="img/perro policia.jpg" class="d-block w-100" alt="Perro Policía">
          </div>
          <div class="carousel-item" data-bs-interval="3000">
            <img src="img/perroperu.png" class="d-block w-100" alt="Perro Peruano 2">
          </div>
          <div class="carousel-item" data-bs-interval="3000">
            <img src="img/perro gold.jpeg" class="d-block w-100" alt="Perro Gold">
          </div>
        </div>
        
        <button class="carousel-control-prev" type="button" data-bs-target="#dogCarousel" data-bs-slide="prev">
          <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#dogCarousel" data-bs-slide="next">
          <span class="carousel-control-next-icon" aria-hidden="true"></span>
        </button>
      </div>
    </div>
  </div>

  <div class="info-banner" role="list">
    <div class="info-banner__item" role="listitem">
      <div class="info-banner__icon">💉</div>
      <div class="info-banner__text">
        <strong>Vacunados y esterilizados</strong>
        <span>Todos listos para su nuevo hogar</span>
      </div>
    </div>
    <div class="info-banner__item" role="listitem">
      <div class="info-banner__icon">🏥</div>
      <div class="info-banner__text">
        <strong>Atención veterinaria 24/7</strong>
        <span>Equipo médico siempre disponible</span>
      </div>
    </div>
    <div class="info-banner__item" role="listitem">
      <div class="info-banner__icon">📋</div>
      <div class="info-banner__text">
        <strong>Adopción responsable</strong>
        <span>Proceso guiado paso a paso</span>
      </div>
    </div>
    <div class="info-banner__item" role="listitem">
      <div class="info-banner__icon">🔄</div>
      <div class="info-banner__text">
        <strong>Seguimiento post-adopción</strong>
        <span>Acompañamiento durante 4 meses</span>
      </div>
    </div>
  </div>

  <section class="section section--light">
    <div class="section__label">¿Por qué adoptar?</div>
    <h2 class="section__title">Adoptar es un acto de amor<br>con impacto real.</h2>

    <div class="why-grid">
      <div class="why-card">
        <div class="why-card__icon">🐕</div>
        <h3>Salvas dos vidas</h3>
        <p>La del perro que adoptas y la del que podrá ocupar su lugar. Cada adopción libera espacio para nuevos rescates.</p>
      </div>
      <div class="why-card">
        <div class="why-card__icon">✅</div>
        <h3>Llegan listos</h3>
        <p>Todos nuestros perros están esterilizados, vacunados, desparasitados y con chequeo veterinario completo.</p>
      </div>
      <div class="why-card">
        <div class="why-card__icon">❤️</div>
        <h3>Compañía sin igual</h3>
        <p>Los perros rescatados saben lo que es la lealtad. Te devolverán cada día en forma de amor puro.</p>
      </div>
    </div>
  </section>

  <div class="shelter-grid">
    <div class="shelter-grid__content">
      <div class="section__label">Nuestro albergue</div>
      <h2 class="section__title">Un refugio que se<br>siente como casa.</h2>
      <p>Somos un albergue ubicado en Lima, Perú, dedicado al cuidado, rescate y rehabilitación de perros en situación de abandono desde 2014.</p>
    </div>
    <div class="shelter-grid__image">
      <img src="img/voluntaria.jpeg" alt="Voluntaria" loading="lazy">
    </div>
  </div>

  <section class="section section--light" style="text-align:center">
    <div class="section__label">Proceso de adopción</div>
    <h2 class="section__title">Simple, responsable y seguro.</h2>
    <div class="steps-grid">
      <div class="step">
        <div class="step__num">1</div>
        <h4>Elige tu compañero</h4>
        <p>Completa la ficha de adopción con tus datos reales desde la sección Perros.</p>
      </div>
      <div class="step">
        <div class="step__num">2</div>
        <h4>Entrevista</h4>
        <p>Nuestro equipo te contactará en 48h para una breve entrevista.</p>
      </div>
      <div class="step">
        <div class="step__num">3</div>
        <h4>Visita al albergue</h4>
        <p>Ven a conocer en persona a tu futuro compañero.</p>
      </div>
      <div class="step">
        <div class="step__num">4</div>
        <h4>¡A casa!</h4>
        <p>Firmamos el contrato de adopción responsable y ¡es tuyo!</p>
      </div>
    </div>
  </section>

</section>

<section class="cta-banner">
  <h2>¿Listo para cambiar una vida hoy?</h2>
  <p>Da el primer paso. Tu esfuerzo y nuestro apoyo están esperando.</p>
  <a href="perros.php" class="btn btn--primary btn--lg">Ver perros en adopción</a>
</section>

<?php include 'modelo/footer.php'; ?>