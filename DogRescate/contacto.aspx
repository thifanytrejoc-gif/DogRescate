<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="contacto.aspx.cs" Inherits="DogRescate.contacto" %>
<%@ Register TagPrefix="uc" TagName="Header" Src="~/modelo/Header.ascx" %>
<%@ Register TagPrefix="uc" TagName="Footer" Src="~/modelo/Footer.ascx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" href="estilos/styles.css" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Dog Rescate</title>
    
<style type="text/css">

.contacto-page {
    width: 100%;
    background: #FFFFFF;
    font-family: 'Trebuchet MS', Arial, sans-serif;
    color: #243047;
    overflow: hidden;
}

.contact {
    padding: 140px 7% 100px;
    background: linear-gradient(180deg, #F0F5FF 0%, #FFFFFF 55%);
}

.contact__header {
    max-width: 800px;
    margin: 0 auto 65px;
    text-align: center;
}

.contact__badge,
.contact-form-label {
    display: inline-block;
    color: #E8521A;
    font-size: 12px;
    font-weight: bold;
    letter-spacing: 4px;
    text-transform: uppercase;
    margin-bottom: 18px;
}

.contact__header h1 {
    font-family: Georgia, serif;
    font-size: clamp(38px, 5vw, 62px);
    color: #294783;
    line-height: 1.15;
    margin: 0 0 22px;
    letter-spacing: -1px;
}

.contact__header p {
    color: #68748A;
    font-size: 16px;
    line-height: 1.9;
    margin: 0;
}

.contact__content {
    max-width: 1250px;
    margin: auto;
    display: grid;
    grid-template-columns: 1fr 1.05fr;
    gap: 45px;
    align-items: stretch;
}

.contact__info {
    display: grid;
    gap: 14px;
}

.contact__item {
    display: flex;
    align-items: center;
    gap: 18px;
    background: #FFFFFF;
    padding: 18px 22px;
    border: 1px solid #E7EBF3;
    border-radius: 16px;
    box-shadow: 0 5px 20px rgba(41,71,131,0.04);
    transition: transform 0.25s, box-shadow 0.25s;
}

.contact__item:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 25px rgba(41,71,131,0.10);
}

.contact__icon {
    width: 50px;
    height: 50px;
    min-width: 50px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #FFF0E9;
    color: #E8521A;
    border-radius: 14px;
}

.contact__text strong {
    display: block;
    color: #294783;
    font-size: 14px;
    margin-bottom: 5px;
}

.contact__text p {
    color: #68748A;
    font-size: 13px;
    line-height: 1.7;
    margin: 0;
}

.contact__link,
.contact__social-links a {
    color: #68748A;
    text-decoration: none;
    transition: color 0.2s;
}

.contact__link:hover,
.contact__social-links a:hover {
    color: #E8521A;
}

.contact__map {
    min-height: 480px;
    overflow: hidden;
    border-radius: 22px;
    border: 6px solid #FFFFFF;
    box-shadow: 0 15px 45px rgba(41,71,131,0.12);
    background: #E7EBF3;
}

.contact__map iframe {
    display: block;
    width: 100%;
    height: 100%;
    min-height: 480px;
    border: 0;
}

.contact-form-section {
    position: relative;
    background: #F5F7FC;
    padding: 110px 7%;
    display: grid;
    grid-template-columns: 0.85fr 1.15fr;
    gap: 65px;
    align-items: center;
}

.contact-form-section::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 5px;
    background: linear-gradient(90deg, #294783, #E8521A);
}

.contact-form-info {
    max-width: 460px;
}

.contact-form-info h2 {
    color: #294783;
    font-family: Georgia, serif;
    font-size: clamp(34px, 4vw, 50px);
    line-height: 1.2;
    letter-spacing: -1px;
    margin: 0 0 22px;
}

.contact-form-info > p {
    color: #68748A;
    font-size: 15px;
    line-height: 1.9;
    margin: 0 0 35px;
}

.contact-form-extra {
    display: flex;
    flex-direction: column;
    gap: 18px;
}

.contact-extra-item {
    display: flex;
    align-items: center;
    gap: 15px;
}

.contact-extra-icon {
    width: 46px;
    height: 46px;
    min-width: 46px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #FFFFFF;
    color: #E8521A;
    border: 1px solid #E8ECF5;
    border-radius: 13px;
    box-shadow: 0 4px 12px rgba(41,71,131,0.04);
}

.contact-extra-item strong {
    display: block;
    color: #294783;
    font-size: 14px;
    margin-bottom: 5px;
}

.contact-extra-item p {
    color: #68748A;
    font-size: 13px;
    line-height: 1.6;
    margin: 0;
}

.contact-form-card {
    min-width: 0;
    background: #FFFFFF;
    padding: 42px;
    border-radius: 24px;
    border: 1px solid #E5EAF3;
    box-shadow: 0 20px 60px rgba(41,71,131,0.10);
    box-sizing: border-box;
}

.contact-form-card table {
    width: 100% !important;
    height: auto !important;
    border-collapse: collapse;
    table-layout: fixed;
}

.contact-form-card tr {
    height: auto !important;
}

.contact-form-card td {
    width: auto !important;
    height: auto !important;
    padding: 10px 8px !important;
    vertical-align: middle;
    font-family: 'Trebuchet MS', Arial, sans-serif;
    font-size: 12px;
    font-weight: bold;
    letter-spacing: 0.7px;
    color: #294783;
    box-sizing: border-box;
}

.contact-form-card td:first-child:not([colspan]) {
    width: 35% !important;
}

.contact-form-card td:last-child:not([colspan]) {
    width: 65% !important;
}

.contact-form-card input[type="text"],
.contact-form-card textarea {
    display: block;
    width: 100% !important;
    max-width: 100%;
    box-sizing: border-box;
    background: #F8FAFD;
    border: 1.5px solid #E0E6F0;
    border-radius: 12px;
    padding: 14px 16px;
    color: #243047;
    font-family: 'Trebuchet MS', Arial, sans-serif;
    font-size: 14px;
    font-weight: normal;
    letter-spacing: normal;
    outline: none;
    transition: border-color 0.25s, box-shadow 0.25s;
}

.contact-form-card input[type="text"] {
    height: 48px !important;
}

.contact-form-card textarea {
    height: 150px !important;
    resize: vertical;
    line-height: 1.6;
}

.contact-form-card input[type="text"]:focus,
.contact-form-card textarea:focus {
    background: #FFFFFF;
    border-color: #E8521A;
    box-shadow: 0 0 0 4px rgba(232,82,26,0.09);
}

.contact-form-card input[type="submit"] {
    display: block;
    width: 100% !important;
    height: 52px !important;
    margin-top: 10px;
    background: #E8521A !important;
    color: #FFFFFF !important;
    border: none;
    border-radius: 12px;
    font-family: 'Trebuchet MS', Arial, sans-serif;
    font-size: 15px;
    font-weight: bold;
    letter-spacing: 2px;
    cursor: pointer;
    transition: background 0.25s, transform 0.25s,
                box-shadow 0.25s;
}

.contact-form-card input[type="submit"]:hover {
    background: #D74612 !important;
    transform: translateY(-2px);
    box-shadow: 0 10px 22px rgba(232,82,26,0.22);
}

.contact-form-card span[style*="color:Red"],
.contact-form-card span[style*="color:#CC0000"] {
    font-size: 12px;
}

.contact-form-card ul {
    color: #C83A27;
    font-size: 13px;
    font-weight: normal;
    line-height: 1.7;
}

</style>

</head>
<body>
    <form id="form1" runat="server">

<uc:Header ID="Header1" runat="server" />

<main class="contacto-page">
    <section class="contact">
        <header class="contact__header">
            <span class="contact__badge">VISÍTANOS</span>
            <h1>Cómo llegar y contactarnos.</h1>
            <p>Te esperamos para conocer a nuestros perros en persona.<br />
               Recomendamos agendar tu visita con anticipación.</p>
        </header>

        <div class="contact__content">
            <section class="contact__info">
                <article class="contact__item">
                    <span class="contact__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                            <circle cx="12" cy="10" r="3"></circle>
                        </svg>
                    </span>
                    <div class="contact__text">
                        <strong>Dirección</strong>
                        <p>Av. de los Rescates 1234, Miraflores<br />Lima 15074, Perú</p>
                    </div>
                </article>

                <article class="contact__item">
                    <span class="contact__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <circle cx="12" cy="12" r="10"></circle>
                            <polyline points="12 6 12 12 16 14"></polyline>
                        </svg>
                    </span>
                    <div class="contact__text">
                        <strong>Horario de atención</strong>
                        <p>Lunes a Viernes: 10:00 – 18:00<br />
                           Sábados y Domingos: 09:00 – 17:00</p>
                    </div>
                </article>

                <article class="contact__item">
                    <span class="contact__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
                        </svg>
                    </span>
                    <div class="contact__text">
                        <strong>Teléfono / WhatsApp</strong>
                        <p><a class="contact__link"
                              href="https://wa.me/51994676551?text=Hola%2C%20quisiera%20informaci%C3%B3n%20sobre%20el%20proceso%20de%20adopci%C3%B3n."
                              target="_blank" rel="noopener noreferrer">+51 994 676 551</a></p>
                    </div>
                </article>

                <article class="contact__item">
                    <span class="contact__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                    </span>
                    <div class="contact__text">
                        <strong>Correo electrónico</strong>
                        <p>
                        <a class="contact__link" href="mailto:dogrescate14@gmail.com">
                        dogrescate14@gmail.com
                        </a>
                        </p>
                    </div>
                </article>

                <article class="contact__item">
                    <span class="contact__icon">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <circle cx="18" cy="5" r="3"></circle>
                            <circle cx="6" cy="12" r="3"></circle>
                            <circle cx="18" cy="19" r="3"></circle>
                            <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line>
                            <line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line>
                        </svg>
                    </span>
                    <div class="contact__text">
                        <strong>Redes sociales</strong>
                        <p class="contact__social-links">
                            <a href="https://www.instagram.com/dog.cafecito?stkn=b3V6YWUzdXIyMTV6"
                               target="_blank" rel="noopener noreferrer">Instagram: @dog.cafecito</a>
                            <br />
                            <a href="https://www.facebook.com/share/1C35NMkUp7/"
                               target="_blank" rel="noopener noreferrer">Facebook: Dog Cafecito</a>
                        </p>
                    </div>
                </article>
            </section>

            <section class="contact__map">
                <iframe src="https://www.google.com/maps?q=Miraflores,Lima,Peru&amp;output=embed"
                        loading="lazy" allowfullscreen=""></iframe>
            </section>
        </div>
    </section>

    <section class="contact-form-section">
        <div class="contact-form-info">
            <span class="contact-form-label">ESCRÍBENOS</span>
            <h2>¿Tienes alguna pregunta?</h2>
            <p>Si deseas conocer más sobre nuestros perros, el proceso de adopción
               o quieres programar una visita al albergue, puedes enviarnos un mensaje.</p>

            <div class="contact-form-extra">
                <div class="contact-extra-item">
                    <span class="contact-extra-icon">
                        <svg width="21" height="21" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                            <path d="M12 13.5c-2.33 0-4.31 1.46-5.11 3.5-.64 1.63.57 3.5 2.32 3.5h5.58c1.75 0 2.96-1.87 2.32-3.5-.8-2.04-2.78-3.5-5.11-3.5zM7.5 11.5c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm9 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm-6.5-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2zm4 0c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/>
                        </svg>
                    </span>
                    <p><strong>Adopciones</strong>Te orientamos durante todo el proceso.</p>
                </div>
                <div class="contact-extra-item">
                    <span class="contact-extra-icon">
                        <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                            <polyline points="9 22 9 12 15 12 15 22"></polyline>
                        </svg>
                    </span>
                    <p><strong>Visitas</strong>Agenda una visita para conocer a nuestros perros.</p>
                </div>
                <div class="contact-extra-item">
                    <span class="contact-extra-icon">
                        <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                        </svg>
                    </span>
                    <p><strong>Ayuda</strong>Resolveremos cualquier duda que tengas.</p>
                </div>
            </div>
        </div>

        <div class="contact-form-card">

        <table class="auto-style1">
            <tr>
                <td class="auto-style9">NOMBRE</td>
                <td class="auto-style10">
                    <asp:TextBox ID="txtNombre" runat="server" Height="33px" Width="452px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtNombre" ErrorMessage="Campo vacio" ForeColor="#CC0000" Display="Dynamic">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">CORREO ELECTRONICO</td>
                <td class="auto-style7">
                    <asp:TextBox ID="txtCorreo" runat="server" Height="35px" Width="439px"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtCorreo" ErrorMessage="Correo incorrecto" ForeColor="#CC0000" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">*</asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4" colspan="2"> MENSAJE</td>
            </tr>
            <tr>
                <td class="auto-style5" colspan="2">
                    <asp:TextBox ID="txtMensaje" runat="server" Height="107px" TextMode="MultiLine" Width="810px"></asp:TextBox> 
                    <br />
                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" />
                </td>
            </tr>
            <tr>
                <td class="auto-style6" colspan="2">
                    <asp:Button ID="Button1" runat="server"
    CssClass="auto-style8"
    Text="ENVIAR"
    Width="819px"
    CausesValidation="True"
    OnClick="Button1_Click" />
                </td>
            </tr>
        </table>

        </div>
    </section>
</main>

<uc:Footer ID="Footer1" runat="server" />
    </form>
</body>
</html>