<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Footer.ascx.cs" Inherits="DogRescate.modelo.Footer" %>

<style type="text/css">
    .footer__social-btn {
        display: inline-flex !important;
        align-items: center !important;
        justify-content: center !important;
        color: #f1f5f9 !important;
        transition: all 0.2s ease !important;
    }

    .footer__social-btn svg {
        stroke: currentColor !important;
    }

    .footer__social-btn:hover {
        color: #ffffff !important;
        background-color: #f26522 !important;
        border-color: #f26522 !important;
        transform: translateY(-2px);
    }
</style>

<footer class="footer" role="contentinfo">

    <div class="footer__top">

        <div class="footer__brand">

            <div class="navbar__logo" style="gap:10px;display:flex;align-items:center;">
                <div class="navbar__logo-icon" style="color:#ffffff;display:inline-flex;align-items:center;justify-content:center;">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M12 13.5c-2.33 0-4.31 1.46-5.11 3.5-.64 1.63.57 3.5 2.32 3.5h5.58c1.75 0 2.96-1.87 2.32-3.5-.8-2.04-2.78-3.5-5.11-3.5zM7.5 11.5c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm9 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm-6.5-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm4 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                    </svg>
                </div>

                <span class="navbar__logo-name" style="font-size:16px;">
                    Dog Rescate
                </span>
            </div>

            <p>
                Albergue dedicado al rescate y adopción responsable de perros
                en Lima, Perú. Desde 2014 transformando vidas.
            </p>

            <div class="footer__socials">

                <a href="#" class="footer__social-btn" aria-label="Instagram">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#f1f5f9" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect>
                        <path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path>
                        <line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line>
                    </svg>
                </a>

                <a href="#" class="footer__social-btn" aria-label="Facebook">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#f1f5f9" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"></path>
                    </svg>
                </a>

                <a href="#" class="footer__social-btn" aria-label="WhatsApp">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#f1f5f9" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
                    </svg>
                </a>

                <a href="#" class="footer__social-btn" aria-label="TikTok">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#f1f5f9" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <path d="M9 12a4 4 0 1 0 4 4V4a5 5 0 0 0 5 5"></path>
                    </svg>
                </a>

            </div>

        </div>


        <div class="footer__col">

            <div class="footer__col-title">
                Navegación
            </div>

            <ul>
                <li>
                    <a href="Inicio.aspx">Inicio</a>
                </li>

                <li>
                    <a href="Mascotas.aspx">Perros</a>
                </li>

                <li>
                    <a href="contacto.aspx">Contacto</a>
                </li>
            </ul>

        </div>


        <div class="footer__col">

            <div class="footer__col-title">
                Adopción
            </div>

            <ul>
                <li>
                    <a href="Inicio.aspx">Inicio</a>
                </li>

                <li>
                    <a href="Mascotas.aspx">Perros</a>
                </li>

                <li>
                    <a href="contacto.aspx">Contacto</a>
                </li>

                <li>
                    <a href="nosotros.aspx">Nosotros</a>
                </li>
            </ul>

        </div>


        <div class="footer__col">

            <div class="footer__col-title">
                Contacto
            </div>

            <ul>
                <li>
                    <a href="tel:+51987654321">
                        +51 987 654 321
                    </a>
                </li>

                <li>
                    <a href="mailto:hola@dogrescate.org">
                        hola@dogrescate.org
                    </a>
                </li>

                <li>
                    <a href="#">
                        Miraflores, Lima
                    </a>
                </li>

                <li>
                    <a href="#">
                        Ver mapa
                    </a>
                </li>
            </ul>

        </div>

    </div>


    <div class="footer__bottom">

        <p>
            © 2024 Dog Rescate · Hecho con
            <svg width="14" height="14" viewBox="0 0 24 24" fill="#f26522" style="vertical-align:-2px;margin:0 2px;" aria-hidden="true">
                <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
            </svg>
            para los que todavía esperan un hogar.
        </p>

        <p>
            <a href="#">Política de privacidad</a>

            &nbsp;·&nbsp;

            <a href="#">Términos de uso</a>
        </p>

    </div>

</footer>