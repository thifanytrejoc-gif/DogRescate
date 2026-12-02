<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="DogRescate.Inicio" %>

<%@ Register Src="~/modelo/Header.ascx" TagName="Header" TagPrefix="uc" %>
<%@ Register Src="~/modelo/Footer.ascx" TagName="Footer" TagPrefix="uc" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <title>Dog Rescate</title>

    <link href="estilos/styles.css" rel="stylesheet" type="text/css" />
    <script src="js/adopciones.js"></script>

</head>

<body class="pagina-inicio">

    <form id="form1" runat="server">

        <asp:ScriptManager ID="ScriptManager1" runat="server" />

        <uc:Header ID="Header1" runat="server" />

        <section id="inicio">

            <div class="hero">

                <div class="hero__content">

                    <span class="hero__badge">Plataforma Digital de Adopción</span>

                    <h1 class="hero__title">
                        Cada huella<br />merece un <em>hogar.</em>
                    </h1>

                    <p class="hero__desc">
                        En Dog Rescate creemos que adoptar no es solo salvar una vida,
                        es transformar la tuya. Conoce a los perros que esperan
                        formar parte de tu familia.
                    </p>

                    <div class="hero__actions">

                        <a href="Mascotas.aspx" class="btn btn--primary btn--lg">
                            Ver perros en adopción

                            <svg width="16" height="16"
                                 viewBox="0 0 16 16"
                                 fill="none"
                                 stroke="currentColor"
                                 stroke-width="2">
                                <path d="M3 8h10M9 4l4 4-4 4" />
                            </svg>
                        </a>

                        <a href="contacto.aspx"
                           class="btn btn--outline btn--lg">
                            Visítanos
                        </a>

                    </div>

                    <div class="hero__stats">

                        <div class="hero__stat">
                            <strong>320+</strong>
                            <small>Adopciones</small>
                        </div>

                        <div class="hero__stat">
                            <strong>100%</strong>
                            <small>Verificados</small>
                        </div>

                        <div class="hero__stat">
                            <strong>24/7</strong>
                            <small>Soporte digital</small>
                        </div>

                    </div>

                </div>

                <div class="hero__image">

                    <asp:AdRotator
                        ID="AdRotator1"
                        runat="server"
                        AdvertisementFile="~/datos/Anuncios.xml"
                        CssClass="hero__adrotator" />

                </div>

            </div>

            <div class="info-banner" role="list">

                <div class="info-banner__item" role="listitem">
                    <div class="info-banner__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M3 7V5a2 2 0 0 1 2-2h2"></path>
                            <path d="M17 3h2a2 2 0 0 1 2 2v2"></path>
                            <path d="M21 17v2a2 2 0 0 1-2 2h-2"></path>
                            <path d="M7 21H5a2 2 0 0 1-2-2v-2"></path>
                            <circle cx="12" cy="10" r="3"></circle>
                            <path d="M7 18a5 5 0 0 1 10 0"></path>
                        </svg>
                    </div>
                    <div class="info-banner__text">
                        <strong>Identidad Facial</strong>
                        <span>Registro seguro con escaneo</span>
                    </div>
                </div>

                <div class="info-banner__item" role="listitem">
                    <div class="info-banner__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="m18 2 4 4"></path>
                            <path d="m17 7 3-3"></path>
                            <path d="M19 9 8.7 19.3c-1 1-2.5 1-3.4 0l-.6-.6c-1-1-1-2.5 0-3.4L15 5"></path>
                            <path d="m9 11 4 4"></path>
                            <path d="m5 19-3 3"></path>
                            <path d="m14 4 6 6"></path>
                        </svg>
                    </div>
                    <div class="info-banner__text">
                        <strong>Salud Garantizada</strong>
                        <span>Vacunados</span>
                    </div>
                </div>

                <div class="info-banner__item" role="listitem">
                    <div class="info-banner__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"></path>
                            <rect x="8" y="2" width="8" height="4" rx="1" ry="1"></rect>
                            <path d="m9 14 2 2 4-4"></path>
                        </svg>
                    </div>
                    <div class="info-banner__text">
                        <strong>Gestión Digital</strong>
                        <span>Solicitud rápida en línea</span>
                    </div>
                </div>

                <div class="info-banner__item" role="listitem">
                    <div class="info-banner__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <polyline points="23 4 23 10 17 10"></polyline>
                            <polyline points="1 20 1 14 7 14"></polyline>
                            <path d="M3.51 9a9 9 0 0 1 14.85-3.36L23 10M1 14l4.64 4.36A9 9 0 0 0 20.49 15"></path>
                        </svg>
                    </div>
                    <div class="info-banner__text">
                        <strong>Seguimiento</strong>
                        <span>Acompañamiento post-adopción</span>
                    </div>
                </div>

            </div>

            <!-- POR QUÉ ADOPTAR -->
            <section class="section section--light why-section">

                <!-- DISTRIBUCIÓN EN DOS COLUMNAS -->
                <div class="why-top-grid">

                    <div class="why-intro">

                        <div class="section__label">
                            ¿Por qué adoptar?
                        </div>

                        <h2 class="section__title">
                            Adoptar es un acto de amor<br />
                            <span>con impacto real.</span>
                        </h2>

                        <p class="why-description">
                            Darle un hogar a un perro no solo cambia su vida.
                            También puede llenar la tuya de compañía, cariño y
                            momentos inolvidables.
                        </p>

                    </div>

                    <!-- COLUMNA DERECHA: ENCUESTA -->
                    <div class="adoption-survey-card">

                        <div class="adoption-survey-card__image">

                            <img src="img/preparado_adoptar.jpg"
                                 alt="Perrito esperando una familia" />

                        </div>

                        <div class="adoption-survey-card__content">

                            <span class="adoption-survey-card__label">
                                ADOPCIÓN RESPONSABLE
                            </span>

                            <h2>
                                ¿Estás preparado para adoptar?
                            </h2>

                            <p>
                                Descubre si estás listo para recibir a un nuevo
                                compañero y brindarle el amor y los cuidados
                                que necesita.
                            </p>

                            <a href="Encuesta.aspx"
                               class="btn btn--primary btn--lg">

                                Realizar encuesta
                                <span aria-hidden="true">→</span>

                            </a>

                        </div>

                    </div>

                </div>

                <div class="why-grid">

                    <!-- TARJETA 1 -->
                    <div class="why-card">

                        <div class="why-card__image">

                            <img src="img/perro golden.jpg"
                                 alt="Perro esperando un hogar" />

                        </div>

                        <div class="why-card__content">

                            <div class="why-card__icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                    <path d="M12 13.5c-2.33 0-4.31 1.46-5.11 3.5-.64 1.63.57 3.5 2.32 3.5h5.58c1.75 0 2.96-1.87 2.32-3.5-.8-2.04-2.78-3.5-5.11-3.5zM7.5 11.5c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm9 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm-6.5-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm4 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                                </svg>
                            </div>

                            <h3>Segunda oportunidad</h3>

                            <p>
                                Cambias la vida de un perro que espera encontrar
                                una familia que lo quiera y lo cuide.
                            </p>

                        </div>

                    </div>

                    <!-- TARJETA 2 -->
                    <div class="why-card">

                        <div class="why-card__image why-card__image--green">

                            <div class="why-card__big-icon">

                                <img src="img/perrovacunado.jpg"
                                     alt="Perro rescatado" />

                            </div>

                        </div>

                        <div class="why-card__content">

                            <div class="why-card__icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <polyline points="20 6 9 17 4 12"></polyline>
                                </svg>
                            </div>

                            <h3>Listos para su nuevo hogar</h3>

                            <p>
                                Los perros cuentan con atención y cuidados
                                necesarios para comenzar una nueva etapa
                                junto a su familia.
                            </p>

                        </div>

                    </div>

                    <!-- TARJETA 3 -->
                    <div class="why-card">

                        <div class="why-card__image why-card__image--warm">

                            <div class="why-card__big-icon">

                                <img src="img/perrosjuntos.jpg"
                                     alt="Perro rescatado" />

                            </div>

                        </div>

                        <div class="why-card__content">

                            <div class="why-card__icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                </svg>
                            </div>

                            <h3>Compañía incondicional</h3>

                            <p>
                                Un perro adoptado puede convertirse en ese
                                compañero que estará contigo en cada momento.
                            </p>

                        </div>

                    </div>

                </div>

            </section>

            <!-- SOBRE LA PLATAFORMA -->
            <div class="shelter-grid">

                <div class="shelter-grid__content">

                    <div class="section__label">
                        Nuestra Plataforma
                    </div>

                    <h2 class="section__title">
                        Hacemos la adopción<br />
                        más segura y accesible.
                    </h2>

                    <p>
                        Dog Rescate es un sistema web diseñado
                        para facilitar el proceso de adopción de
                        mascotas, asegurando que cada perrito
                        llegue a un entorno seguro mediante la
                        verificación de la identidad de los adoptantes.
                    </p>

                </div>

                <div class="shelter-grid__image">

                    <img src="img/voluntaria.jpeg"
                         alt="Voluntaria"
                         loading="lazy" />

                </div>

            </div>

            <!-- PROCESO DE ADOPCIÓN -->
            <section class="section section--light adoption-process"
                     style="text-align:center">

                <div class="section__label">
                    Proceso de adopción
                </div>

                <h2 class="section__title">
                    Simple, responsable y seguro.
                </h2>

                <asp:Accordion ID="AccordionAdopcion"
                    runat="server"
                    CssClass="accordion-adopcion"
                    HeaderCssClass="accordion-adopcion__header"
                    HeaderSelectedCssClass="accordion-adopcion__header--selected"
                    ContentCssClass="accordion-adopcion__content"
                    FadeTransitions="true"
                    TransitionDuration="250"
                    AutoSize="None"
                    RequireOpenedPane="true">

                    <Panes>

                        <asp:AccordionPane ID="PaneElegir" runat="server">
                            <Header>
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" style="vertical-align:-3px;margin-right:8px;" aria-hidden="true">
                                    <path d="M12 13.5c-2.33 0-4.31 1.46-5.11 3.5-.64 1.63.57 3.5 2.32 3.5h5.58c1.75 0 2.96-1.87 2.32-3.5-.8-2.04-2.78-3.5-5.11-3.5zM7.5 11.5c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm9 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm-6.5-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm4 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                                </svg>1. Elige a tu mascota y registrate
                            </Header>
                            <Content>
                                Explora las fotos de los perritos disponibles
                                y crea tu cuenta realizando la validación
                                con reconocimiento facial.
                            </Content>
                        </asp:AccordionPane>

                        <asp:AccordionPane ID="PaneEntrevista" runat="server">
                            <Header>
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="vertical-align:-3px;margin-right:8px;" aria-hidden="true">
                                    <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"></path>
                                    <rect x="8" y="2" width="8" height="4" rx="1" ry="1"></rect>
                                    <line x1="9" y1="12" x2="15" y2="12"></line>
                                    <line x1="9" y1="16" x2="13" y2="16"></line>
                                </svg>2. Envía tu solicitud
                            </Header>
                            <Content>
                                Completa el formulario de adopción en línea
                                directamente desde tu panel de usuario.
                            </Content>
                        </asp:AccordionPane>

                        <asp:AccordionPane ID="PaneVisita" runat="server">
                            <Header>
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="vertical-align:-3px;margin-right:8px;" aria-hidden="true">
                                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                    <polyline points="9 22 9 12 15 12 15 22"></polyline>
                                </svg>3. Evaluación
                            </Header>
                            <Content>
                                El administrador revisa tu solicitud y,
                                al ser aprobada, se coordina el encuentro
                                con la mascota.
                            </Content>
                        </asp:AccordionPane>

                        <asp:AccordionPane ID="PaneCasa" runat="server">
                            <Header>
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="vertical-align:-3px;margin-right:8px;" aria-hidden="true">
                                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                </svg>4. ¡Finaliza la adopción!
                            </Header>
                            <Content>
                                Firmas la adopción responsable en el sistema
                                y recibes a tu nuevo compañero en casa.
                            </Content>
                        </asp:AccordionPane>

                    </Panes>

                </asp:Accordion>

            </section>

        </section>

        <section class="cta-banner">

            <h2>
                ¿Listo para cambiar una vida hoy?
            </h2>

            <p>
                Inicia tu proceso de adopción de forma rápida y segura.
            </p>

            <a href="Mascotas.aspx"
               class="btn btn--primary btn--lg">
                Ver perros disponibles
            </a>

        </section>

        <!-- FOOTER ORIGINAL -->
        <uc:Footer ID="Footer1" runat="server" />

        <!-- MODAL DE INFORMACIÓN DE PERROS ADOPTADOS -->
        <div id="dogModal"
             class="dog-modal-overlay"
             aria-hidden="true">

            <div class="dog-modal"
                 role="dialog"
                 aria-modal="true"
                 aria-labelledby="dogModalNombre">

                <button type="button"
                        class="dog-modal__close"
                        id="dogModalCerrar"
                        aria-label="Cerrar">
                    &times;
                </button>

                <img id="dogModalImagen"
                     class="dog-modal__imagen"
                     src="img/perro-golden.jpg"
                     alt="Perro adoptado" />

                <div class="dog-modal__body">

                    <div class="dog-modal__label">
                        Historia de adopción
                    </div>

                    <h2 id="dogModalNombre"></h2>

                    <div class="dog-modal__datos">

                        <p>
                            <strong>Fecha:</strong>
                            <span id="dogModalFecha"></span>
                        </p>

                        <p>
                            <strong>Sexo:</strong>
                            <span id="dogModalSexo"></span>
                        </p>

                    </div>

                    <p id="dogModalComentario"
                       class="dog-modal__comentario">
                    </p>

                </div>

            </div>

        </div>

    </form>

</body>
</html>