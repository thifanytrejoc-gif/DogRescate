<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Nosotros.aspx.cs" Inherits="DogRescate.Nosotros" MaintainScrollPositionOnPostBack="true" ResponseEncoding="utf-8" %>
<%@ Register TagPrefix="uc" TagName="Header" Src="~/modelo/Header.ascx" %>
<%@ Register TagPrefix="uc" TagName="Footer" Src="~/modelo/Footer.ascx" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Nosotros</title>
    <link rel="stylesheet" href="estilos/styles.css" />

    <style>

        .about-card-title {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .about-card-icon {
            width: 34px;
            height: 34px;
            min-width: 34px;
            border-radius: 10px;
            background-color: #fff3eb;
            color: #fd6f21;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(253, 111, 33, 0.2);
        }

        .testimonios-wizard-ctrl {
            max-width: 700px;
            margin: 0 auto;
        }

        .testimonios-wizard-ctrl table {
            border: none !important;
            width: 100% !important;
        }
        .testimonio-step {
            padding: 0 !important;
            border: none !important;
        }

        .testimonios-wizard-ctrl .wizard-btn {
            background: #ff7a00;
            color: #fff;
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            font-size: 18px;
            cursor: pointer;
            margin: 16px 6px 0;
        }
        .testimonios-wizard-ctrl .wizard-btn:hover {
            background: #e56b00;
        }

        .hero__image img {
            border-radius: 20px;
            width: 100%;
            height: 900px;
            object-fit: cover;
        }

        .accordion-valores {
            display: block;
            width: 100%;
        }
        .accordion-valores .accordionHeader {
            display: block;
            background: #fff;
            border-radius: 12px;
            padding: 16px 20px;
            margin-top: 10px;
            cursor: pointer;
            font-weight: 600;
            font-size: 1rem;
            font-family: 'Poppins', 'Segoe UI', Arial, sans-serif;
            color: #1c1c1e;
            box-shadow: 0 2px 8px rgba(0,0,0,.05);
        }
        .accordion-valores .accordionHeader svg {
            color: #fd6f21;
            vertical-align: -3px;
            margin-right: 10px;
            transition: color 0.2s ease;
        }
        .accordion-valores .accordionHeader:after {
            content: '+';
            float: right;
            font-weight: 700;
            color: #fd6f21;
        }
        .accordion-valores .accordionHeaderSelected {
            background: #fd6f21;
            color: #fff;
            border-radius: 12px 12px 0 0;
        }
        .accordion-valores .accordionHeaderSelected svg {
            color: #ffffff;
        }
        .accordion-valores .accordionHeaderSelected:after {
            content: '−';
            color: #fff;
        }
        .accordion-valores .accordionContent {
            display: block;
            background: #fff;
            border-radius: 0 0 12px 12px;
            padding: 14px 20px 18px;
            color: #666;
            font-size: .9rem;
            font-family: 'Poppins', 'Segoe UI', Arial, sans-serif;
            line-height: 1.6;
            box-shadow: 0 2px 8px rgba(0,0,0,.05);
        }
        .accordion-valores .accordionContent p {
            margin: 0;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">

    <uc:Header runat="server" ID="Header1" />

    <ajaxToolkit:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server" />

    <main>

    <section class="hero hero--nosotros">

    <div class="hero__content">

        <span class="hero__badge">CONÓCENOS</span>

        <h1 class="hero__title">
            Más que un albergue,<br />
            construimos <span>hogares</span><br />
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
        <asp:AdRotator
            ID="AdRotatorNosotros"
            runat="server"
            AdvertisementFile="~/datos/AnunciosNosotros.xml" />
    </div>

</section>

<section class="section section--light">

    <div class="sobre-grid">

        <div class="sobre-texto">

    <div class="section__label">
        CONOCE MÁS SOBRE NOSOTROS
    </div>

    <h2 class="section__title">
        Transformando vidas,<br />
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
        class="sobre-imagen-principal" />
</div>
        <div class="sobre-info">

            <div class="why-card about-card">

    <img src="img/mision.jpg" alt="Misión" />

    <div class="about-card-content">
        <h3 class="about-card-title">
            <span class="about-card-icon">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <circle cx="12" cy="12" r="10"></circle>
                    <circle cx="12" cy="12" r="6"></circle>
                    <circle cx="12" cy="12" r="2"></circle>
                </svg>
            </span>
            Misión
        </h3>

        <p>
            Brindar una segunda oportunidad a perros en situación de abandono mediante su rescate,
            cuidado y adopción responsable. Trabajamos para conectar cada mascota con familias
            comprometidas, promoviendo el bienestar animal y una convivencia responsable.
        </p>
    </div>

</div>

<div class="why-card about-card">

    <img src="img/vision.jpg" alt="Visión" />

    <div class="about-card-content">
        <h3 class="about-card-title">
            <span class="about-card-icon">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                    <circle cx="12" cy="12" r="3"></circle>
                </svg>
            </span>
            Visión
        </h3>

        <p>
            Ser la plataforma líder en adopción responsable de mascotas en el Perú, reconocida por
            integrar tecnología innovadora y procesos seguros que faciliten la adopción y ayuden a
            reducir el abandono animal.
        </p>
    </div>

</div>

<div class="why-card about-card">

    <img src="img/impacto.jpg" alt="Impacto" />

    <div class="about-card-content">

        <h3 class="about-card-title">
            <span class="about-card-icon">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <path d="M12 13.5c-2.33 0-4.31 1.46-5.11 3.5-.64 1.63.57 3.5 2.32 3.5h5.58c1.75 0 2.96-1.87 2.32-3.5-.8-2.04-2.78-3.5-5.11-3.5zM7.5 11.5c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm9 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm-6.5-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm4 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                </svg>
            </span>
            Nuestro Impacto
        </h3>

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

    <asp:UpdatePanel ID="UpdatePanelTestimonios" runat="server">
    <ContentTemplate>
    <asp:Wizard
        ID="WizardTestimonios"
        runat="server"
        CssClass="testimonios-wizard-ctrl"
        DisplaySideBar="false"
        HeaderText=""
        DisplayCancelButton="false"
        NavigationButtonStyle-CssClass="wizard-btn"
        StartNextButtonText="&#10095;"
        StepPreviousButtonText="&#10094;"
        StepNextButtonText="&#10095;"
        FinishPreviousButtonText="&#10094;"
        FinishCompleteButtonText="&#10095;"
        StepStyle-CssClass="testimonio-step">

        <WizardSteps>

            <asp:WizardStep runat="server" Title="María y Toby">
                <div class="why-card">
                    <img src="img/adoptante1.jpg" alt="María y Toby" class="nosotros-img" />
                    <h3>María y Toby</h3>
                    <p>
                        Toby llegó a nuestra vida cuando buscábamos un compañero de aventuras.
                        Desde el primer día llenó cada rincón de nuestro hogar con energía, cariño y momentos inolvidables.
                        Hoy no imaginamos nuestras caminatas, viajes y tardes en familia sin él.
                        Adoptarlo fue una decisión que transformó nuestra vida para siempre.
                    </p>
                </div>
            </asp:WizardStep>

            <asp:WizardStep runat="server" Title="Familia Mendoza y Max">
                <div class="why-card">
                    <img src="img/adoptante2.jpg" alt="Familia Mendoza y Max" class="nosotros-img" />
                    <h3>Familia Mendoza y Max</h3>
                    <p>
                        Max pasó de vivir en las calles a convertirse en un miembro querido de nuestra familia.
                        Al principio necesitó tiempo para confiar, pero poco a poco descubrió que tenía un hogar donde siempre sería amado.
                        Su alegría, ternura y ganas de jugar nos recuerdan cada día el poder de una segunda oportunidad.
                    </p>
                </div>
            </asp:WizardStep>

            <asp:WizardStep runat="server" Title="Javier y Rocky">
                <div class="why-card">
                    <img src="img/adoptante3.jpg" alt="Javier y Rocky" class="nosotros-img" />
                    <h3>Javier y Rocky</h3>
                    <p>
                        Rocky llegó a nuestra vida cuando más lo necesitábamos.
                        Al principio era tímido y desconfiado, pero con paciencia y cariño se convirtió en el compañero más alegre de la familia.
                        Hoy cada paseo, cada juego y cada momento a su lado nos recuerda que adoptar fue una de las mejores decisiones que hemos tomado.
                    </p>
                </div>
            </asp:WizardStep>

            <asp:WizardStep runat="server" Title="Familia Gómez y Thor">
                <div class="why-card">
                    <img src="img/adoptante4.jpg" alt="Familia Gómez y Thor" class="nosotros-img" />
                    <h3>Familia Gómez y Thor</h3>
                    <p>
                        Thor encontró un hogar lleno de amor y nosotros encontramos un amigo incondicional.
                        Su nobleza y entusiasmo conquistaron a toda la familia desde el primer momento.
                        Cada día nos recibe con la misma felicidad y nos demuestra que adoptar cambia vidas, tanto para ellos como para nosotros.
                    </p>
                </div>
            </asp:WizardStep>

            <asp:WizardStep runat="server" Title="Andrea y Luna">
                <div class="why-card">
                    <img src="img/adoptante5.jpg" alt="Andrea y Luna" class="nosotros-img" />
                    <h3>Andrea y Luna</h3>
                    <p>
                        Luna llegó a nuestra familia en un momento muy especial y rápidamente se ganó el corazón de todos.
                        Con su dulzura y personalidad juguetona se convirtió en la compañera inseparable de nuestros hijos.
                        Hoy es parte de cada celebración, paseo y recuerdo importante que compartimos juntos.
                    </p>
                </div>
            </asp:WizardStep>

            <asp:WizardStep runat="server" Title="José y Bruno">
                <div class="why-card">
                    <img src="img/adoptante6.jpg" alt="José y Bruno" class="nosotros-img" />
                    <h3>José y Bruno</h3>
                    <p>
                        Bruno nos enseñó el verdadero significado de la lealtad y el amor incondicional.
                        Lo que comenzó como una oportunidad para darle un hogar terminó convirtiéndose en una experiencia que cambió nuestras vidas.
                        Su compañía constante y su cariño nos recuerdan cada día lo valioso que es adoptar.
                    </p>
                </div>
            </asp:WizardStep>

        </WizardSteps>

    </asp:Wizard>
    </ContentTemplate>
    </asp:UpdatePanel>

</section>


<section class="valores-proceso">

    <div class="columna-valores">

        <span class="section__label">
            Nuestros valores
        </span>

        <h2 class="section__title">
            Lo que nos inspira cada día
        </h2>

        <ajaxToolkit:Accordion
            ID="AccordionValores"
            runat="server"
            CssClass="accordion-valores"
            HeaderCssClass="accordionHeader"
            HeaderSelectedCssClass="accordionHeaderSelected"
            ContentCssClass="accordionContent"
            SelectedIndex="0"
            TransitionDuration="150"
            FramesPerSecond="30"
            RequireOpenedPane="false"
            AutoSize="None">
            <Panes>
                <ajaxToolkit:AccordionPane runat="server" ID="PaneCompromiso">
                    <Header>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                        </svg>Compromiso
                    </Header>
                    <Content>
                        <p>
                            Trabajamos para garantizar el bienestar
                            de cada mascota antes, durante y después
                            de la adopción.
                        </p>
                    </Content>
                </ajaxToolkit:AccordionPane>
                <ajaxToolkit:AccordionPane runat="server" ID="PaneResponsabilidad">
                    <Header>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="m11 17 2 2a1 1 0 1 0 3-3"></path>
                            <path d="m14 14 2.5 2.5a1 1 0 1 0 3-3l-3.88-3.88a3 3 0 0 0-4.24 0l-.88.88a1 1 0 1 1-3-3l2.81-2.81a5.79 5.79 0 0 1 7.06-.87l.47.28a2 2 0 0 0 1.42.25L21 4"></path>
                            <path d="m21 3 1 11h-2"></path>
                            <path d="M3 3 2 14l6.5 6.5a1 1 0 1 0 3-3"></path>
                            <path d="M3 4h8"></path>
                        </svg>Responsabilidad
                    </Header>
                    <Content>
                        <p>
                            Promovemos adopciones conscientes para
                            asegurar hogares seguros y permanentes.
                        </p>
                    </Content>
                </ajaxToolkit:AccordionPane>
                <ajaxToolkit:AccordionPane runat="server" ID="PaneInnovacion">
                    <Header>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M9 18h6"></path>
                            <path d="M10 22h4"></path>
                            <path d="M15.09 14c.18-.98.65-1.74 1.41-2.5A4.65 4.65 0 0 0 18 8 6 6 0 0 0 6 8c0 1 .23 2.23 1.5 3.5A4.61 4.61 0 0 1 8.91 14"></path>
                        </svg>Innovación
                    </Header>
                    <Content>
                        <p>
                            Utilizamos tecnología inteligente para
                            mejorar la experiencia de adopción.
                        </p>
                    </Content>
                </ajaxToolkit:AccordionPane>
            </Panes>
        </ajaxToolkit:Accordion>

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
        <img src="img/registro.jpg" alt="Registro seguro" />
    </div>

    <div class="timeline-item">
        <div class="timeline-circle">2</div>
        <h4>Reconocimiento facial</h4>
        <p>Validamos identidad para mayor seguridad.</p>
        <img src="img/facial.jpg" alt="Reconocimiento facial" />
    </div>

    <div class="timeline-item">
        <div class="timeline-circle">3</div>
        <h4>Solicitud inteligente</h4>
        <p>Analizamos compatibilidad con la mascota.</p>
        <img src="img/solicitud.jpg" alt="Solicitud inteligente" />
    </div>

    <div class="timeline-item">
        <div class="timeline-circle">4</div>
        <h4>Seguimiento</h4>
        <p>Monitoreamos el bienestar tras la adopción.</p>
        <img src="img/seguimiento.jpg" alt="Seguimiento" />
    </div>

        </div>

    </div>

</section>

<section class="section equipo-seccion">
    <style>
        .equipo-seccion { padding: 70px 20px; text-align: center; }

        .equipo-grid { display: flex; flex-wrap: wrap; justify-content: center;
                       gap: 22px; max-width: 1000px; margin: 35px auto 0; }

        .equipo-card { flex: 0 0 220px; background: #fff; border-radius: 16px; padding: 26px 16px;
                       box-shadow: 0 4px 14px rgba(0,0,0,.08); transition: transform .25s, box-shadow .25s; }
        .equipo-card:hover { transform: translateY(-8px); box-shadow: 0 10px 24px rgba(0,0,0,.15); }

        .equipo-foto { width: 90px; height: 90px; object-fit: cover; border-radius: 50%;
                       display: block; margin: 0 auto 12px; border: 3px solid #fde7dc; }

        .equipo-card h3 { margin: 0 0 6px; font-size: 17px; color: #1a1a18; }
        .equipo-card p { margin: 0; font-size: 14px; color: #f26522; font-weight: 600; }
    </style>

    <span class="section__label">NUESTRO EQUIPO</span>
    <h2 class="section__title">Las personas detrás de Dog Rescate</h2>
    <p class="section__intro">
        Siete estudiantes con un mismo objetivo: Facilitar la adopción responsable usando tecnología.
    </p>

    <div class="equipo-grid">
        <div class="equipo-card"><img src="img/equipo/ochoa.jpg" alt="Angela Ochoa" class="equipo-foto" /><h3>Angela Ochoa</h3><p>Líder de Marketing</p></div>
        <div class="equipo-card"><img src="img/equipo/ruelas.jpg" alt="Jerson Ruelas" class="equipo-foto" /><h3>Jerson Ruelas</h3><p>Fundador</p></div>
        <div class="equipo-card"><img src="img/equipo/ramos.jpg" alt="Oscar Ramos" class="equipo-foto" /><h3>Oscar Ramos</h3><p>Periodista</p></div>
        <div class="equipo-card"><img src="img/equipo/sotacuro.jpg" alt="Renzo Sotacuro" class="equipo-foto" /><h3>Renzo Sotacuro</h3><p>Líder de Ayuda</p></div>
        <div class="equipo-card"><img src="img/equipo/trejo.jpg" alt="Thifany Trejo" class="equipo-foto" /><h3>Thifany Trejo</h3><p>Gerente General</p></div>
        <div class="equipo-card"><img src="img/equipo/valverde.jpg" alt="Ivana Valverde" class="equipo-foto" /><h3>Ivana Valverde</h3><p>Analista Comercial</p></div>
        <div class="equipo-card"><img src="img/equipo/ynfanzon.jpg" alt="Sara Ynfanzón" class="equipo-foto" /><h3>Sara Ynfanzón</h3><p>Creadora de Contenido</p></div>
    </div>
</section>


<section class="cta-banner">
    <h2>Juntos podemos cambiar una vida</h2>

    <p>
        Cada adopción representa una nueva oportunidad para una mascota
        y una experiencia inolvidable para una familia.
    </p>

    <a href="Mascotas.aspx" class="btn btn--primary btn--lg">
        Ver mascotas en adopción
    </a>
</section>
        

    </main>

    <uc:Footer runat="server" ID="Footer1" />

    </form>
</body>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            document.querySelectorAll(".impacto-item strong").forEach(function (el) {
                var meta = parseInt(el.textContent, 10);
                if (isNaN(meta)) return;
                var actual = 0, paso = Math.max(1, Math.ceil(meta / 50));
                var t = setInterval(function () {
                    actual += paso;
                    if (actual >= meta) { actual = meta; clearInterval(t); }
                    el.textContent = actual;
                }, 30);
            });
        });
    </script>

</html>