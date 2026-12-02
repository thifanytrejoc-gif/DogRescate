<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="formUser.aspx.cs" Inherits="perros.formUser" %>

<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Mi Perfil - Dog Rescate</title>

    <link href="~/estilos/bootstrap.css" rel="stylesheet" type="text/css" runat="server" />
    <link href="~/estilos/estilos.css" rel="stylesheet" type="text/css" runat="server" />
    <link href="~/estilos/styles.css" rel="stylesheet" type="text/css" runat="server" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet" />

    <style type="text/css">
        html { scroll-behavior: smooth; }

        html, body {
            margin: 0; padding: 0; width: 100%; height: 100%;
            font-family: 'DM Sans', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5; color: #333333;
        }

        #form1 { display: flex; flex-direction: column; min-height: 100vh; width: 100%; }

        .user-container {
            flex: 1; display: flex; flex-direction: column; align-items: center;
            padding: 130px 20px 60px 20px; box-sizing: border-box; width: 100%;
        }

        .u-card {
            background-color: #ffffff; width: 100%; max-width: 980px;
            padding: 40px 50px; border-radius: 28px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08); box-sizing: border-box;
            margin-bottom: 28px; scroll-margin-top: 110px;
        }

        .u-heading {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 28px; font-weight: 700; color: #1a1a1a;
            margin: 0 0 6px 0; display: flex; align-items: center; gap: 10px;
        }
        .u-heading i { color: #f26522; font-size: 24px; }

        .u-sub { font-size: 16px; color: #555555; margin: 0 0 26px 0; line-height: 1.5; }

        .u-greeting { display: flex; align-items: center; gap: 18px; margin-bottom: 4px; }
        .profile-avatar {
            width: 64px; height: 64px; object-fit: cover; border-radius: 50%;
            border: 3px solid #f26522; flex-shrink: 0;
        }
        .u-greeting .u-heading { margin: 0; }

        .u-request {
            display: flex; align-items: center; gap: 20px; background-color: #fff1de;
            border-radius: 22px; padding: 24px; margin-bottom: 36px;
        }
        .u-pet-badge {
            width: 96px; height: 96px; border-radius: 50%; border: 3px solid #f26522;
            color: #f26522; font-weight: 700; font-size: 17px; display: flex;
            align-items: center; justify-content: center; flex-shrink: 0; background-color: #ffffff;
        }
        .u-request-info { flex: 1; min-width: 0; }
        .u-pet-name { font-size: 21px; font-weight: 700; color: #f26522; margin: 0 0 4px 0; }
        .u-request-id { font-size: 16px; color: #333333; margin: 0; }

        .u-pill {
            display: inline-block; background-color: #ffc20e; color: #1a1a1a; font-size: 14px;
            font-weight: 700; padding: 11px 18px; border-radius: 12px; white-space: nowrap;
        }
        .u-pill-ok { background-color: #d4f3dc; color: #1a7a35; }
        .u-pill-danger { background-color: #fde2e1; color: #b91c1c; }

        .u-steps { display: flex; border-top: 1px solid #e6e6e6; padding-top: 18px; gap: 10px; }
        .u-step { flex: 1; text-align: center; padding: 0 6px; }

        .u-dot {
            width: 28px; height: 28px; border-radius: 50%; margin: 0 auto 14px auto;
            box-sizing: border-box; border: 2px solid #d9d9d9; background-color: #ececec; position: relative;
        }
        .u-dot::after {
            content: ""; position: absolute; top: 50%; left: 50%; width: 12px; height: 12px;
            margin: -6px 0 0 -6px; border-radius: 50%; background-color: #cfcfcf;
        }
        .u-step.is-done .u-dot { border-color: #1fa84a; background-color: #ffffff; }
        .u-step.is-done .u-dot::after { background-color: #1fa84a; }
        .u-step.is-active .u-dot { border-color: #ffd9c4; background-color: #ffffff; box-shadow: 0 0 10px rgba(242, 101, 34, 0.45); }
        .u-step.is-active .u-dot::after { background-color: #f26522; }

        .u-step-title { font-size: 16px; font-weight: 500; color: #1a1a1a; margin: 0 0 10px 0; line-height: 1.3; }
        .u-step-desc { font-size: 13px; color: #666666; margin: 0; line-height: 1.5; }
        .u-step .btn-user-action { margin-top: 14px; padding: 11px 20px; font-size: 13px; }
        .u-step .btn-user-outline { padding: 9px 18px; }

        .u-support { margin-top: 26px; padding-top: 6px; display: flex; gap: 26px; flex-wrap: wrap; align-items: center; }
        .u-support a {
            color: #1a1a1a; font-weight: 500; font-size: 16px; text-decoration: none;
            display: inline-flex; align-items: center; gap: 8px;
        }
        .u-support a:hover { color: #f26522; }
        .u-support a.u-cancel { color: #999999; font-size: 14px; }
        .u-support a.u-cancel:hover { color: #c0392b; }

        .u-pets { display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 20px; }
        .u-pet-card { background-color: #f7f8fa; border-radius: 20px; padding: 16px; text-align: center; }
        .u-pet-card img { width: 100%; height: 160px; object-fit: cover; border-radius: 14px; }
        .u-pet-card h3 {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 22px; color: #1a1a1a; margin: 12px 0 2px 0;
        }
        .u-pet-card span { font-size: 14px; color: #777777; }
        .u-pet-card .btn-user-action { display: block; margin-top: 14px; padding: 11px; font-size: 14px; }

        .u-row { display: flex; flex-wrap: wrap; gap: 18px; }
        .u-col-6  { flex: 1 1 calc(50% - 9px); min-width: 220px; }
        .u-col-4  { flex: 1 1 calc(33.333% - 12px); min-width: 160px; }
        .u-col-12 { flex: 1 1 100%; }

        .u-label { display: block; font-size: 14px; font-weight: 500; color: #555555; margin-bottom: 6px; }

        .u-input {
            width: 100%; box-sizing: border-box; background-color: #f7f8fa; border: 1px solid #dddddd;
            border-radius: 12px; padding: 12px 14px; font-size: 15px; color: #333333;
            font-family: inherit; outline: none; transition: all 0.2s ease-in-out;
        }
        .u-input:focus { border-color: #f26522; background-color: #ffffff; box-shadow: 0 0 0 3px rgba(242, 101, 34, 0.15); }
        textarea.u-input { resize: vertical; }
        .u-actions { text-align: right; margin-top: 6px; }

        .u-val {
            display: block; color: #c0392b; font-size: 13px; font-weight: 500; margin-top: 6px;
        }

        .btn-user-action {
            border: none; display: inline-block; background-color: #f26522; color: #ffffff;
            padding: 14px 30px; border-radius: 12px; font-size: 15px; font-weight: bold;
            font-family: inherit; letter-spacing: 0.3px; cursor: pointer; text-align: center;
            text-decoration: none; transition: all 0.2s ease-in-out; box-sizing: border-box;
        }
        .btn-user-action:hover {
            background-color: #e05411; transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.3); color: #ffffff; text-decoration: none;
        }
        .btn-user-outline { background-color: transparent; color: #f26522; border: 2px solid #f26522; padding: 12px 28px; }
        .btn-user-outline:hover { background-color: #f26522; color: #ffffff; }
        .btn-user-dark { background-color: #1a1a1a; }
        .btn-user-dark:hover { background-color: #333333; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25); }

        .u-scan { text-align: center; }
        .u-scan .u-heading { justify-content: center; }

        #webcam {
            width: 100%; max-width: 420px; border-radius: 18px; border: 2px solid #dddddd;
            background: #000000; transform: scaleX(-1);
        }

        .u-hidden { display: none; }
        .u-btn-group { display: flex; justify-content: center; gap: 10px; flex-wrap: wrap; }

        .u-scan-status {
            display: inline-block; background-color: #f0f2f5; border-radius: 10px;
            padding: 10px 16px; font-size: 14px; color: #555555; margin-bottom: 20px;
        }
        #lblEstadoFacial { color: #d99a00; }

        .u-section-title {
            font-size: 20px;
            font-weight: 700;
            color: #1a1a1a;
            margin: 30px 0 16px 0;
            padding-top: 26px;
            border-top: 1px solid #e6e6e6;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .u-section-title::before {
            content: "";
            width: 5px;
            height: 24px;
            border-radius: 3px;
            background-color: #f26522;
        }

        .u-banner {
            display: flex;
            align-items: center;
            gap: 16px;
            background-color: #fff1de;
            border-radius: 18px;
            padding: 18px 22px;
            margin-bottom: 24px;
        }
        .u-banner-icon {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background-color: #ffffff;
            border: 2px solid #f26522;
            color: #f26522;
            font-size: 22px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .u-banner-title { margin: 0 0 2px 0; font-size: 16px; font-weight: 700; color: #f26522; }
        .u-banner-text  { margin: 0; font-size: 14px; color: #555555; line-height: 1.5; }

        .seg-report-list { display: flex; flex-direction: column; gap: 12px; margin-top: 20px; }
        .seg-report-item {
            display: flex; align-items: center; gap: 16px; background: #f7f8fa;
            border: 1px solid #e6e6e6; border-radius: 14px; padding: 14px 16px;
        }
        .seg-report-item img { width: 72px; height: 72px; object-fit: cover; border-radius: 10px; flex-shrink: 0; }

        @media (max-width: 800px) {
            .u-card { padding: 28px 22px; border-radius: 22px; }
            .u-request { flex-wrap: wrap; }
            .u-steps { flex-direction: column; gap: 22px; }
            .u-heading { font-size: 24px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <uc:Header ID="HeaderControl" runat="server" />

        <div class="user-container">

            <!-- 1. TARJETA PRINCIPAL DE SEGUIMIENTO DE SOLICITUD -->
            <div class="u-card">

                <div class="u-greeting">
                    <asp:Image ID="imgFotoPerfil" runat="server" CssClass="profile-avatar"/>                    
                    <h1 class="u-heading">
                        <span>Hola, <asp:Label ID="lblNombreUsuario" runat="server"></asp:Label></span>
                        <span>&#128075;</span>
                    </h1>
                </div>
                <p class="u-sub" style="margin-top:8px;"><asp:Label ID="lblSubtitulo" runat="server"></asp:Label></p>

                <asp:Panel ID="pnlSeguimiento" runat="server">

                    <div class="u-request">
                        <div class="u-pet-badge">Mascota</div>
                        <div class="u-request-info">
                            <p class="u-pet-name"><asp:Label ID="lblMascotaSolicitud" runat="server"></asp:Label></p>
                            <p class="u-request-id">ID de Solicitud: <asp:Label ID="lblIdSolicitud" runat="server"></asp:Label></p>
                        </div>
                        <span id="pillEstado" class="u-pill">PENDIENTE DE ESCANEO</span>
                    </div>

                    <div class="u-steps">
                        <div class="u-step is-done" id="step1">
                            <div class="u-dot"></div>
                            <p class="u-step-title">Solicitud Enviada</p>
                            <p class="u-step-desc">Tu formulario ha sido recibido el <asp:Label ID="lblFechaSolicitud" runat="server"></asp:Label>.</p>
                        </div>

                        <div class="u-step is-active" id="step2">
                            <div class="u-dot"></div>
                            <p class="u-step-title">Validación de Identidad IA</p>
                            <p class="u-step-desc" id="step2Desc">Pendiente &middot; Debes completar el escaneo facial.</p>
                            <a href="validacionRostro.aspx?origen=perfil" id="btnIrEscaneo" class="btn-user-action">IR AL ESCANEO</a>
                        </div>

                        <div class="u-step" id="step3">
                            <div class="u-dot"></div>
                            <p class="u-step-title">Contrato de Adopción</p>
                            <p class="u-step-desc" id="step3Desc">Se habilita después de validar tu identidad.</p>
                            <a href="ContratoAdopcion.aspx" id="btnIrContrato" class="btn-user-action" style="display:none;">FIRMAR CONTRATO</a>
                        </div>

                        <div class="u-step" id="step4">
                            <div class="u-dot"></div>
                            <p class="u-step-title">Revisión Final del Refugio</p>
                            <p class="u-step-desc" id="step4Desc">Se habilita después de firmar el contrato.</p>
                        </div>
                    </div>

                    <div class="u-support">
                        <a href="ContratoAdopcion.aspx" id="lnkVerComprobante" style="display:none;">
                            <i class="bi bi-file-earmark-pdf-fill" style="color:#f26522;"></i> VER COMPROBANTE DE ADOPCIÓN
                        </a>
                        <a href="Contacto.aspx"><i class="bi bi-headset"></i> CONTACTAR CON SOPORTE</a>
                        <asp:LinkButton ID="btnCancelarSolicitud" runat="server" CssClass="u-cancel" CausesValidation="false"
                            OnClick="btnCancelarSolicitud_Click"
                            OnClientClick="return confirm('¿Seguro que quieres cancelar tu solicitud de adopción?');">
                            <i class="bi bi-x-circle"></i> Cancelar solicitud
                        </asp:LinkButton>
                    </div>

                </asp:Panel>

                <asp:Panel ID="pnlSinSolicitud" runat="server" Visible="false">

                    <h2 class="u-section-title">Elige a quién quieres adoptar</h2>

                    <div class="u-banner">
                        <div class="u-banner-icon"><i class="bi bi-heart-fill"></i></div>
                        <div>
                            <p class="u-banner-title">Inicia tu proceso de adopción</p>
                            <p class="u-banner-text">Escoge una mascota, completa la solicitud y valida tu identidad. Te acompañamos en cada paso.</p>
                        </div>
                    </div>

                    <div class="u-pets">
                        <asp:Repeater ID="rptElegir" runat="server">
                            <ItemTemplate>
                                <div class="u-pet-card">
                                    <img src='<%# ResolveUrl("~/" + Eval("Foto")) %>' alt='<%# Eval("Nombre") %>' />
                                    <h3><%# Eval("Nombre") %></h3>
                                    <span><%# Eval("Edad") %> &middot; <%# Eval("Tamano") %></span>
                                    <a href='<%# ResolveUrl("~/FormularioAdopcion.aspx?id=" + Eval("Id")) %>' class="btn-user-action">Solicitar adopción</a>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                </asp:Panel>

            </div>

            <!-- 2. PANEL POST-ADOPCIÓN  -->
            <asp:Panel ID="pnlCompromiso30Dias" runat="server" Visible="false" CssClass="u-card">
                <h2 class="u-heading"><i class="bi bi-calendar2-check-fill"></i> Seguimiento Post-Adopción (30 Días)</h2>
                <p class="u-sub">Comparte el estado de salud y adaptación de tu nueva mascota durante su primer mes en casa.</p>

                <div class="u-banner" style="justify-content: space-between; flex-wrap: wrap;">
                    <div style="display:flex; align-items:center; gap:16px;">
                        <div class="u-banner-icon"><i class="bi bi-award-fill"></i></div>
                        <div>
                            <p class="u-banner-title">Adopción Oficial: <asp:Label ID="lblCodigoAdopcionActiva" runat="server"></asp:Label></p>
                            <p class="u-banner-text">
                                Compromiso vigente hasta el <strong><asp:Label ID="lblFechaLimite30" runat="server"></asp:Label></strong>
                                (<asp:Label ID="lblDiasRestantes30" runat="server"></asp:Label>).
                            </p>
                        </div>
                    </div>
                    <asp:HyperLink ID="hlDescargarContratoPdf" runat="server" Target="_blank"
                        CssClass="btn-user-action" style="padding: 11px 20px; font-size: 13px;">
                        <i class="bi bi-file-earmark-pdf-fill"></i> Descargar Contrato PDF
                    </asp:HyperLink>
                </div>

                <asp:HiddenField ID="hfAdopcionActivaId" runat="server" />

                <div class="u-row">
                    <div class="u-col-6">
                        <label class="u-label">Fotografía actual de tu mascota</label>
                        <asp:FileUpload ID="fuFotoSeguimiento" runat="server" CssClass="u-input" />
                        <asp:RequiredFieldValidator ID="rfvFotoSeg" runat="server" ControlToValidate="fuFotoSeguimiento"
                            ErrorMessage="Selecciona una fotografía actual." CssClass="u-val" Display="Dynamic" ValidationGroup="Seguimiento30" />
                    </div>
                    <div class="u-col-6">
                        <label class="u-label">Testimonio de salud y adaptación</label>
                        <asp:TextBox ID="txtTestimonioSeguimiento" runat="server" TextMode="MultiLine" Rows="2"
                            CssClass="u-input" placeholder="Cuéntanos cómo se alimenta, juega y se adapta a su nuevo hogar..."></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTestSeg" runat="server" ControlToValidate="txtTestimonioSeguimiento"
                            ErrorMessage="Escribe un breve testimonio." CssClass="u-val" Display="Dynamic" ValidationGroup="Seguimiento30" />
                    </div>
                    <div class="u-col-12 u-actions">
                        <asp:Button ID="btnEnviarSeguimiento30" runat="server" Text="Enviar Evidencia de Salud"
                            CssClass="btn-user-action" ValidationGroup="Seguimiento30" OnClick="btnEnviarSeguimiento30_Click" />
                    </div>
                </div>

                <!-- Historial de reportes enviados -->
                <div class="seg-report-list">
                    <asp:Repeater ID="rptEvidenciasUsuario" runat="server">
                        <ItemTemplate>
                            <div class="seg-report-item">
                                <img src='<%# ResolveUrl(Eval("FotoRuta").ToString()) %>' alt="Seguimiento" />
                                <div style="flex:1;">
                                    <div style="font-size:12px; color:#777; margin-bottom:4px;">
                                        Enviado el <%# Convert.ToDateTime(Eval("FechaEnvio")).ToString("dd/MM/yyyy HH:mm") %> &middot;
                                        <strong>Estado: <%# Eval("EstadoRevision") %></strong>
                                    </div>
                                    <p style="margin:0; font-size:14px; color:#222;"><%# Eval("Testimonio") %></p>
                                    <%# Eval("ObservacionAdmin") != null && !string.IsNullOrEmpty(Eval("ObservacionAdmin").ToString())
                                        ? $"<p style='margin:6px 0 0 0; font-size:12.5px; color:#1a7a35;'><b>Respuesta del refugio:</b> {Eval("ObservacionAdmin")}</p>"
                                        : "" %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </asp:Panel>

            <!-- 3. TARJETA VERIFICACIÓN FACIAL -->
            <div class="u-card u-scan" id="escaneo">
                <h2 class="u-heading"><i class="bi bi-person-bounding-box"></i> Verificación e Identificación Facial</h2>
                <p class="u-sub">Escanea tu rostro para validar tu identidad y acelerar tus solicitudes de adopción.</p>

                <asp:Panel ID="pnlEstadoFacial" runat="server" CssClass="u-scan-status">
                    <i class="bi bi-shield-lock"></i> Verificación facial: <strong id="lblEstadoFacial">Pendiente</strong>
                </asp:Panel>

                <div id="camaraContainer" class="u-hidden" style="margin-bottom:18px;">
                    <video id="webcam" autoplay playsinline></video>
                    <canvas id="canvas" class="u-hidden"></canvas>
                </div>

                <div class="u-btn-group">
                    <a href="validacionRostro.aspx?origen=perfil" id="btnIniciarCamara" class="btn-user-action btn-user-outline">
                        <i class="bi bi-camera-fill"></i> Abrir Cámara
                    </a>
                </div>
            </div>

            <!-- 4. TARJETA INFORMACIÓN PERSONAL -->
            <div class="u-card">
                <h2 class="u-heading"><i class="bi bi-person-lines-fill"></i> Información Personal</h2>
                <p class="u-sub">Mantén tus datos al día para que el refugio pueda contactarte.</p>

                <div class="u-row">
                    <div class="u-col-6">
                        <label class="u-label">Correo Electrónico</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="u-input" MaxLength="80"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Escribe tu correo electrónico." CssClass="u-val" Display="Dynamic" ValidationGroup="Perfil" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]{2,}$"
                            ErrorMessage="Ingresa un correo válido, por ejemplo nombre@correo.com." CssClass="u-val" Display="Dynamic" ValidationGroup="Perfil" />
                    </div>

                    <div class="u-col-6">
                        <label class="u-label">Teléfono de Contacto</label>
                        <asp:TextBox ID="txtTelefono" runat="server" CssClass="u-input" MaxLength="16"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono"
                            ErrorMessage="Escribe tu teléfono." CssClass="u-val" Display="Dynamic" ValidationGroup="Perfil" />
                        <asp:RegularExpressionValidator ID="revTelefono" runat="server" ControlToValidate="txtTelefono"
                            ValidationExpression="^(\+51\s?)?9\d{8}$"
                            ErrorMessage="Usa un celular de 9 dígitos que empiece con 9 (puedes anteponer +51)." CssClass="u-val" Display="Dynamic" ValidationGroup="Perfil" />
                    </div>

                    <div class="u-col-12">
                        <label class="u-label">Dirección / Ciudad</label>
                        <asp:TextBox ID="txtDireccion" runat="server" CssClass="u-input" MaxLength="100"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion"
                            ErrorMessage="Escribe tu dirección o ciudad." CssClass="u-val" Display="Dynamic" ValidationGroup="Perfil" />
                        <asp:RegularExpressionValidator ID="revDireccion" runat="server" ControlToValidate="txtDireccion"
                            ValidationExpression="^[\s\S]{5,100}$"
                            ErrorMessage="La dirección debe tener entre 5 y 100 caracteres." CssClass="u-val" Display="Dynamic" ValidationGroup="Perfil" />
                    </div>

                    <div class="u-col-12 u-actions">
                        <asp:Button ID="btnGuardarDatos" runat="server" Text="Guardar Cambios"
                            CssClass="btn-user-action btn-user-dark" ValidationGroup="Perfil" OnClick="btnGuardarDatos_Click" />
                    </div>
                </div>
            </div>

            <!-- 5. TARJETA REPORTAR MASCOTA ENCONTRADA -->
            <div class="u-card">
                <h2 class="u-heading"><i class="bi bi-plus-circle-fill"></i> Reportar Mascota Encontrada</h2>
                <p class="u-sub">¿Encontraste un perrito que necesita ayuda? Completa este formulario para que nuestro albergue evalúe su rescate.</p>
                   
                <div class="u-row">
                    <div class="u-col-12">
                        <label class="u-label">Teléfono de contacto</label>
                        <asp:TextBox ID="txtTelefonoRescate" runat="server" CssClass="u-input" MaxLength="9" placeholder="Ej: 987654321"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTelefonoRescate" runat="server" ControlToValidate="txtTelefonoRescate"
                            ErrorMessage="Ingresa tu teléfono de contacto." CssClass="u-val" Display="Dynamic" ValidationGroup="Mascota" />
                        <asp:RegularExpressionValidator ID="revTelefonoRescate" runat="server" ControlToValidate="txtTelefonoRescate"
                            ValidationExpression="^9\d{8}$" ErrorMessage="Ingresa un celular válido de 9 dígitos que empiece con 9."
                            CssClass="u-val" Display="Dynamic" ValidationGroup="Mascota" />
                    </div>

                    <div class="u-col-6">
                        <label class="u-label">Raza / Tipo (opcional)</label>
                        <asp:TextBox ID="txtRazaMascota" runat="server" CssClass="u-input" MaxLength="40" placeholder="Ej: Mestizo, Labrador, etc."></asp:TextBox>
                    </div>

                    <div class="u-col-4">
                        <label class="u-label">Edad Aproximada</label>
                        <asp:TextBox ID="txtEdadMascota" runat="server" CssClass="u-input" MaxLength="20" placeholder="Ej: 2 años / 6 meses"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEdadMascota" runat="server" ControlToValidate="txtEdadMascota"
                            ErrorMessage="Indica la edad aproximada." CssClass="u-val" Display="Dynamic" ValidationGroup="Mascota" />
                    </div>

                    <div class="u-col-4">
                        <label class="u-label">Tamaño</label>
                        <asp:DropDownList ID="ddlTamanoMascota" runat="server" CssClass="u-input">
                            <asp:ListItem Text="Pequeño" Value="Pequeño" />
                            <asp:ListItem Text="Mediano" Value="Mediano" />
                            <asp:ListItem Text="Grande" Value="Grande" />
                        </asp:DropDownList>
                    </div>

                    <div class="u-col-4">
                        <label class="u-label">Género</label>
                        <asp:DropDownList ID="ddlGeneroMascota" runat="server" CssClass="u-input">
                            <asp:ListItem Text="Macho" Value="Macho" />
                            <asp:ListItem Text="Hembra" Value="Hembra" />
                        </asp:DropDownList>
                    </div>

                    <div class="u-col-12">
                        <label class="u-label">Foto del Perrito (opcional)</label>
                        <asp:FileUpload ID="fileFotoMascota" runat="server" CssClass="u-input" />
                        <asp:RegularExpressionValidator ID="revFoto" runat="server" ControlToValidate="fileFotoMascota"
                            ValidationExpression="^.+\.([jJ][pP][gG]|[jJ][pP][eE][gG]|[pP][nN][gG]|[wW][eE][bB][pP])$"
                            ErrorMessage="La foto debe ser JPG, PNG o WEBP." CssClass="u-val" Display="Dynamic" ValidationGroup="Mascota" />
                    </div>

                    <div class="u-col-12">
                        <label class="u-label">Dirección donde encontraste al perrito</label>
                        <asp:TextBox ID="txtUbicacionMascota" runat="server" CssClass="u-input" MaxLength="250" placeholder="Ej: Av. Principal, cuadra 5, frente al parque"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUbicacionMascota" runat="server" ControlToValidate="txtUbicacionMascota"
                            ErrorMessage="Indica dónde encontraste al perrito." CssClass="u-val" Display="Dynamic" ValidationGroup="Mascota" />
                    </div>

                    <div class="u-col-12">
                        <label class="u-label">Distrito</label>
                        <asp:TextBox ID="txtDistritoMascota" runat="server" CssClass="u-input" MaxLength="100" placeholder="Ej: La Victoria"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDistritoMascota" runat="server" ControlToValidate="txtDistritoMascota"
                            ErrorMessage="Indica el distrito." CssClass="u-val" Display="Dynamic" ValidationGroup="Mascota" />
                    </div>

                    <div class="u-col-12">
                        <label class="u-label">Estado del Perrito</label>
                        <asp:DropDownList ID="ddlCondicionMascota" runat="server" CssClass="u-input">
                            <asp:ListItem Text="Aparentemente saludable" Value="Saludable" />
                            <asp:ListItem Text="Herido" Value="Herido" />
                            <asp:ListItem Text="Enfermo" Value="Enfermo" />
                            <asp:ListItem Text="Desnutrido" Value="Desnutrido" />
                            <asp:ListItem Text="No estoy seguro" Value="Desconocido" />
                        </asp:DropDownList>
                    </div>

                    <div class="u-col-12 u-actions">
                        <asp:Button ID="btnRegistrarMascota" runat="server" Text="Enviar Reporte 🐾"
                            CssClass="btn-user-action" ValidationGroup="Mascota" OnClick="btnRegistrarMascota_Click" />
                    </div>
                </div>
            </div>

        </div>

        <uc:Footer ID="FooterControl" runat="server" />

    </form>

    <script type="text/javascript">
        var identidadVerificada = <%= IdentidadOk ? "true" : "false" %>;
        var contratoFirmado = <%= ContratoOk ? "true" : "false" %>;
        var estadoSolicitud = "<%= EstadoSolicitudActual %>";

        function actualizarProgresoAdopcion() {
            var pill = document.getElementById('pillEstado');
            var step2 = document.getElementById('step2');
            var step2Desc = document.getElementById('step2Desc');
            var btnEscaneo = document.getElementById('btnIrEscaneo');

            var step3 = document.getElementById('step3');
            var step3Desc = document.getElementById('step3Desc');
            var btnContrato = document.getElementById('btnIrContrato');

            var step4 = document.getElementById('step4');
            var step4Desc = document.getElementById('step4Desc');
            var lnkComprobante = document.getElementById('lnkVerComprobante');

            if (identidadVerificada) {
                var lbl = document.getElementById('lblEstadoFacial');
                if (lbl) {
                    lbl.innerText = "Validación aceptada";
                    lbl.style.color = "#1fa84a";
                }

                var btnCam = document.getElementById('btnIniciarCamara');
                if (btnCam) {
                    btnCam.innerHTML = '<i class="bi bi-check-circle-fill"></i> Identidad Verificada';
                    btnCam.style.backgroundColor = "#1fa84a";
                    btnCam.style.borderColor = "#1fa84a";
                    btnCam.style.color = "#ffffff";
                    btnCam.removeAttribute('href');
                    btnCam.style.cursor = "default";
                    btnCam.style.pointerEvents = "none";
                }

                if (step2) {
                    step2.classList.remove('is-active');
                    step2.classList.add('is-done');
                }
                if (step2Desc) step2Desc.innerText = "Completado · Identidad facial verificada.";
                if (btnEscaneo) btnEscaneo.style.display = "none";

                if (!contratoFirmado) {
                    if (step3) step3.classList.add('is-active');
                    if (step3Desc) step3Desc.innerText = "Pendiente · Lee y firma tu compromiso de adopción.";
                    if (btnContrato) {
                        btnContrato.style.display = "inline-block";
                        btnContrato.className = "btn-user-action";
                        btnContrato.innerHTML = "FIRMAR CONTRATO";
                    }
                    if (pill) pill.innerText = "PENDIENTE DE CONTRATO";
                }
            }

            if (contratoFirmado) {
                if (step3) {
                    step3.classList.remove('is-active');
                    step3.classList.add('is-done');
                }
                if (step3Desc) step3Desc.innerText = "Firmado · Puedes consultar o descargar tu comprobante.";
                if (btnContrato) {
                    btnContrato.style.display = "inline-block";
                    btnContrato.className = "btn-user-action btn-user-outline";
                    btnContrato.innerHTML = '<i class="bi bi-file-earmark-check-fill"></i> VER COMPROBANTE';
                }
                if (lnkComprobante) {
                    lnkComprobante.style.display = "inline-flex";
                }

                if (step4) step4.classList.add('is-active');
                if (step4Desc) step4Desc.innerText = "En proceso · El refugio está revisando tu solicitud.";
                if (pill) pill.innerText = "EN REVISIÓN FINAL";
            }

            var estadoNorm = (estadoSolicitud || "").toLowerCase();
            if (estadoNorm === "aprobada" || estadoNorm === "aprobado") {
                if (step4) {
                    step4.classList.remove('is-active');
                    step4.classList.add('is-done');
                }
                if (step4Desc) step4Desc.innerText = "¡Aprobado! Tu adopción ha sido confirmada por el refugio.";
                if (pill) {
                    pill.innerText = "ADOPCIÓN APROBADA";
                    pill.className = "u-pill u-pill-ok";
                }
            } else if (estadoNorm === "rechazada" || estadoNorm === "rechazado") {
                if (step4) step4.classList.remove('is-active');
                if (step4Desc) step4Desc.innerText = "Solicitud no aprobada. Contáctanos para más información.";
                if (pill) {
                    pill.innerText = "SOLICITUD RECHAZADA";
                    pill.className = "u-pill u-pill-danger";
                }
            }
        }

        window.addEventListener('DOMContentLoaded', actualizarProgresoAdopcion);
    </script>
</body>
</html>