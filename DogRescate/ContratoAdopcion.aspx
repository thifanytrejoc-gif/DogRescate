<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ContratoAdopcion.aspx.cs" Inherits="DogRescate.ContratoAdopcion" %>

<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Contrato de Adopción Responsable</title>

    <link href="~/estilos/bootstrap.css" rel="stylesheet" type="text/css" runat="server" />
    <link href="~/estilos/estilos.css" rel="stylesheet" type="text/css" runat="server" />
    <link href="~/estilos/styles.css" rel="stylesheet" type="text/css" runat="server" />

    <style type="text/css">
        html, body {
            margin: 0;
            padding: 0;
            width: 100%;
            height: 100%;
            font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Roboto, sans-serif;
            background-color: #f0f2f5;
            color: #1e293b;
        }

        #form1 {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            width: 100%;
        }

        .contract-wrapper {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding: 130px 20px 70px 20px;
            box-sizing: border-box;
            width: 100%;
        }

        .contract-card {
            background-color: #ffffff;
            width: 100%;
            max-width: 860px;
            padding: 42px 46px;
            border-radius: 22px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.07);
            box-sizing: border-box;
        }

        @media (max-width: 680px) {
            .contract-card { padding: 28px 20px; }
        }

        /* Encabezado */
        .top-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background-color: #fff3e8;
            color: #f26522;
            font-size: 12px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 999px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .contract-title {
            font-size: 28px;
            font-weight: 800;
            color: #111827;
            margin: 0 0 6px 0;
        }

        .contract-subtitle {
            font-size: 15px;
            color: #64748b;
            margin: 0 0 26px 0;
        }

        /* Banner resumen de solicitud */
        .pet-summary-banner {
            background-color: #ffedd5;
            border: 1px solid #fed7aa;
            border-radius: 16px;
            padding: 20px 24px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 28px;
        }

        .pet-summary-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .pet-circle-badge {
            width: 58px;
            height: 58px;
            border-radius: 50%;
            background-color: #ffffff;
            border: 2px solid #f26522;
            color: #f26522;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .pet-name-label {
            font-size: 20px;
            font-weight: 800;
            color: #f26522;
            display: block;
            line-height: 1.2;
        }

        .sol-meta {
            font-size: 13px;
            color: #475569;
            margin-top: 3px;
        }

        .verified-pill {
            background-color: #d1fae5;
            color: #065f46;
            font-size: 11px;
            font-weight: 800;
            padding: 7px 14px;
            border-radius: 10px;
            letter-spacing: 0.4px;
            text-transform: uppercase;
        }

        /* Barra de progreso */
        .progress-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
        }

        .progress-track {
            width: 100%;
            height: 8px;
            background-color: #e2e8f0;
            border-radius: 999px;
            overflow: hidden;
            margin-bottom: 24px;
        }

        .progress-fill {
            height: 100%;
            width: 0%;
            background: linear-gradient(90deg, #f26522 0%, #16a34a 100%);
            border-radius: 999px;
            transition: width 0.3s ease;
        }

        /* Tarjetas de compromisos */
        .clauses-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 16px;
            margin-bottom: 26px;
        }

        @media (max-width: 700px) {
            .clauses-grid { grid-template-columns: 1fr; }
        }

        .clause-item {
            border: 2px solid #e2e8f0;
            background-color: #f8fafc;
            border-radius: 16px;
            padding: 18px;
            cursor: pointer;
            transition: all 0.22s ease;
            display: flex;
            align-items: flex-start;
            gap: 14px;
            user-select: none;
        }

        .clause-item:hover {
            border-color: #fdba74;
            background-color: #fffaf5;
            transform: translateY(-2px);
        }

        .clause-item.accepted {
            border-color: #16a34a;
            background-color: #f0fdf4;
        }

        .clause-icon {
            width: 42px;
            height: 42px;
            min-width: 42px;
            border-radius: 12px;
            background-color: #fff3e8;
            color: #f26522;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.22s ease;
        }

        .clause-item.accepted .clause-icon {
            background-color: #16a34a;
            color: #ffffff;
        }

        .clause-body {
            flex: 1;
        }

        .clause-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #0f172a;
            margin: 0 0 4px 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .clause-text {
            font-size: 12.8px;
            color: #475569;
            line-height: 1.45;
            margin: 0;
        }

        .clause-check-badge {
            font-size: 11px;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 6px;
            background-color: #e2e8f0;
            color: #64748b;
        }

        .clause-item.accepted .clause-check-badge {
            background-color: #dcfce7;
            color: #15803d;
        }

        /* Caja de firma y aceptación final */
        .signature-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 22px 24px;
            margin-bottom: 24px;
        }

        .signature-row {
            display: flex;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 16px;
        }

        .signature-field {
            flex: 1;
            min-width: 220px;
        }

        .signature-field label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: #475569;
            margin-bottom: 6px;
            text-transform: uppercase;
        }

        .input-firma {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            color: #0f172a;
            background-color: #ffffff;
            box-sizing: border-box;
        }

        .legal-check {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13.5px;
            font-weight: 600;
            color: #1e293b;
            cursor: pointer;
        }

        .legal-check input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #f26522;
            cursor: pointer;
        }

        /* Botones */
        .actions-bar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 14px;
        }

        .btn-back-link {
            background: none;
            border: none;
            color: #64748b;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            padding: 8px 4px;
            text-decoration: none;
        }

        .btn-back-link:hover { color: #0f172a; }

        .btn-sign-contract {
            background-color: #f26522;
            color: #ffffff;
            border: none;
            padding: 14px 32px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 800;
            letter-spacing: 0.4px;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 6px 16px rgba(242, 101, 34, 0.28);
        }

        .btn-sign-contract:hover:not(:disabled) {
            background-color: #e05411;
            transform: translateY(-2px);
        }

        .btn-sign-contract:disabled {
            background-color: #cbd5e1;
            color: #64748b;
            box-shadow: none;
            cursor: not-allowed;
        }

        /* Panel de confirmación y descarga PDF */
        .success-panel {
            text-align: center;
            padding: 15px 10px;
        }

        .success-circle {
            width: 84px;
            height: 84px;
            border-radius: 50%;
            background-color: #dcfce7;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 22px auto;
            box-shadow: 0 0 0 10px rgba(22, 163, 74, 0.08);
        }

        .success-title {
            font-size: 28px;
            font-weight: 800;
            color: #111827;
            margin: 0 0 10px 0;
        }

        .success-desc {
            font-size: 15.5px;
            color: #475569;
            max-width: 560px;
            margin: 0 auto 28px auto;
            line-height: 1.6;
        }

        .receipt-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 22px 26px;
            max-width: 540px;
            margin: 0 auto 30px auto;
            text-align: left;
        }

        .receipt-row {
            display: flex;
            justify-content: space-between;
            padding: 9px 0;
            border-bottom: 1px dashed #cbd5e1;
            font-size: 14px;
        }

        .receipt-row:last-child { border-bottom: none; }
        .receipt-label { color: #64748b; font-weight: 600; }
        .receipt-val { color: #0f172a; font-weight: 700; }

        .status-pending-pill {
            background-color: #fef3c7;
            color: #92400e;
            padding: 3px 10px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
        }

        .success-actions {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: center;
            gap: 14px;
        }

        .btn-download-pdf {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            background-color: #f26522;
            color: #ffffff !important;
            border: none;
            padding: 14px 28px;
            border-radius: 12px;
            font-size: 14.5px;
            font-weight: 800;
            letter-spacing: 0.4px;
            text-decoration: none !important;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 6px 16px rgba(242, 101, 34, 0.28);
        }

        .btn-download-pdf:hover {
            background-color: #e05411;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(242, 101, 34, 0.35);
        }

        .btn-panel-secondary {
            background-color: #f8fafc;
            color: #334155;
            border: 1.5px solid #cbd5e1;
            padding: 13px 26px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 0.3px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-panel-secondary:hover {
            background-color: #f1f5f9;
            border-color: #94a3b8;
            color: #0f172a;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="HeaderControl" runat="server" />

        <div class="contract-wrapper">
            <div class="contract-card">

                <!-- ==================== PANEL 1: ACUERDOS Y COMPROMISO ==================== -->
                <asp:Panel ID="pnlContrato" runat="server">
                    <span class="top-badge">Paso 3 de 4 · Compromiso Legal</span>
                    <h1 class="contract-title">Contrato de Adopción Responsable</h1>
                    <p class="contract-subtitle">Haz clic en cada uno de los 4 compromisos para confirmar su lectura y habilitar tu firma.</p>

                    <div class="pet-summary-banner">
                        <div class="pet-summary-left">
                            <div class="pet-circle-badge">
                                <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"></path>
                                </svg>
                            </div>
                            <div>
                                <asp:Label ID="lblMascota" runat="server" CssClass="pet-name-label" Text="Mascota"></asp:Label>
                                <div class="sol-meta">
                                    Solicitud: <strong><asp:Label ID="lblCodigoSolicitud" runat="server" Text="#AD-0000"></asp:Label></strong>
                                    &nbsp;·&nbsp; Adoptante: <strong><asp:Label ID="lblNombreAdoptante" runat="server"></asp:Label></strong>
                                </div>
                            </div>
                        </div>
                        <span class="verified-pill">Identidad Verificada</span>
                    </div>

                    <div class="progress-header">
                        <span>Compromisos confirmados</span>
                        <span id="lblProgresoTexto">0 de 4 aceptados</span>
                    </div>
                    <div class="progress-track">
                        <div id="barraProgreso" class="progress-fill"></div>
                    </div>

                    <div class="clauses-grid">

                        <!-- Cláusula 1 -->
                        <div class="clause-item" onclick="toggleClausula(this)">
                            <div class="clause-icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                                </svg>
                            </div>
                            <div class="clause-body">
                                <div class="clause-title">
                                    <span>1. Salud y Vacunación</span>
                                    <span class="clause-check-badge">Pendiente</span>
                                </div>
                                <p class="clause-text">Me comprometo a mantener al día su calendario de vacunas, desparasitación y atención veterinaria ante cualquier enfermedad.</p>
                            </div>
                        </div>

                        <!-- Cláusula 2 -->
                        <div class="clause-item" onclick="toggleClausula(this)">
                            <div class="clause-icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                    <polyline points="9 22 9 12 15 12 15 22"></polyline>
                                </svg>
                            </div>
                            <div class="clause-body">
                                <div class="clause-title">
                                    <span>2. Hogar Seguro y Nutrición</span>
                                    <span class="clause-check-badge">Pendiente</span>
                                </div>
                                <p class="clause-text">Garantizo un ambiente limpio, protegido del clima, alimentación balanceada diaria, agua fresca y trato digno sin maltrato.</p>
                            </div>
                        </div>

                        <!-- Cláusula 3 -->
                        <div class="clause-item" onclick="toggleClausula(this)">
                            <div class="clause-icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                                    <polyline points="9 12 11 14 15 10"></polyline>
                                </svg>
                            </div>
                            <div class="clause-body">
                                <div class="clause-title">
                                    <span>3. No Abandono ni Venta</span>
                                    <span class="clause-check-badge">Pendiente</span>
                                </div>
                                <p class="clause-text">La mascota no podrá ser vendida, regalada ni abandonada. Ante cualquier dificultad grave, notificaré de inmediato a Dog Rescate.</p>
                            </div>
                        </div>

                        <!-- Cláusula 4 -->
                        <div class="clause-item" onclick="toggleClausula(this)">
                            <div class="clause-icon">
                                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                    <line x1="16" y1="2" x2="16" y2="6"></line>
                                    <line x1="8" y1="2" x2="8" y2="6"></line>
                                    <line x1="3" y1="10" x2="21" y2="10"></line>
                                </svg>
                            </div>
                            <div class="clause-body">
                                <div class="clause-title">
                                    <span>4. Seguimiento de 30 Días</span>
                                    <span class="clause-check-badge">Pendiente</span>
                                </div>
                                <p class="clause-text">Acepto subir fotografías y reportes de adaptación desde mi panel de usuario durante los primeros 30 días posteriores a la adopción.</p>
                            </div>
                        </div>

                    </div>

                    <div class="signature-box">
                        <div class="signature-row">
                            <div class="signature-field">
                                <label>Firma Digital (Nombre Completo del Adoptante)</label>
                                <asp:TextBox ID="txtFirmaNombre" runat="server" CssClass="input-firma" placeholder="Escribe tu nombre completo"></asp:TextBox>
                            </div>
                            <div class="signature-field" style="max-width: 220px;">
                                <label>Fecha de Suscripción</label>
                                <asp:TextBox ID="txtFechaFirma" runat="server" CssClass="input-firma" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>

                        <label class="legal-check">
                            <asp:CheckBox ID="chkAceptoAcuerdo" runat="server" onclick="validarFormularioContrato()" />
                            <span>He leído y acepto los 4 compromisos del Contrato de Adopción Responsable.</span>
                        </label>
                    </div>

                    <div class="actions-bar">
                        <asp:Button ID="btnVolver" runat="server" Text="← Volver a mi perfil" CssClass="btn-back-link" OnClick="btnVolver_Click" CausesValidation="false" />
                        <asp:Button ID="btnFirmarContrato" runat="server" Text="DE ACUERDO Y FIRMAR CONTRATO" CssClass="btn-sign-contract" OnClick="btnFirmarContrato_Click" />
                    </div>
                </asp:Panel>

                <!-- ==================== PANEL 2: COMPROBANTE Y GENERACIÓN DE PDF ==================== -->
                <asp:Panel ID="pnlCompletado" runat="server" Visible="false">
                    <div class="success-panel">
                        <div class="success-circle">
                            <svg width="44" height="44" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="20 6 9 17 4 12"></polyline>
                            </svg>
                        </div>

                        <span class="top-badge" style="background-color:#dcfce7; color:#15803d;">Contrato Suscrito</span>
                        <h2 class="success-title">¡Felicidades, proceso completado!</h2>
                        <p class="success-desc">
                            Has firmado correctamente tu <strong>Contrato de Adopción Responsable</strong>. 
                            Tu expediente ha pasado a la etapa final; por favor <strong>espera a que tu solicitud sea aprobada</strong> por el administrador del refugio.
                        </p>

                        <div class="receipt-box">
                            <div class="receipt-row">
                                <span class="receipt-label">Código de Solicitud:</span>
                                <span class="receipt-val"><asp:Label ID="lblResCodigo" runat="server"></asp:Label></span>
                            </div>
                            <div class="receipt-row">
                                <span class="receipt-label">Mascota Solicitada:</span>
                                <span class="receipt-val" style="color:#f26522;"><asp:Label ID="lblResMascota" runat="server"></asp:Label></span>
                            </div>
                            <div class="receipt-row">
                                <span class="receipt-label">Adoptante Firmante:</span>
                                <span class="receipt-val"><asp:Label ID="lblResAdoptante" runat="server"></asp:Label></span>
                            </div>
                            <div class="receipt-row">
                                <span class="receipt-label">Fecha de Firma:</span>
                                <span class="receipt-val"><asp:Label ID="lblResFecha" runat="server"></asp:Label></span>
                            </div>
                            <div class="receipt-row">
                                <span class="receipt-label">Estado Actual:</span>
                                <span class="status-pending-pill">En Revisión Final del Refugio</span>
                            </div>
                        </div>

                        <div class="success-actions">
                            <asp:LinkButton ID="btnDescargarPdf" runat="server" CssClass="btn-download-pdf" OnClick="btnDescargarPdf_Click" CausesValidation="false">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                    <polyline points="14 2 14 8 20 8"></polyline>
                                    <line x1="12" y1="18" x2="12" y2="12"></line>
                                    <polyline points="9 15 12 18 15 15"></polyline>
                                </svg>
                                <span>DESCARGAR COMPROBANTE PDF</span>
                            </asp:LinkButton>

                            <asp:Button ID="btnIrPanelUsuario" runat="server" Text="VOLVER A MI PANEL DE USUARIO" CssClass="btn-panel-secondary" OnClick="btnVolver_Click" CausesValidation="false" />
                        </div>
                    </div>
                </asp:Panel>

            </div>
        </div>

        <uc:Footer ID="FooterControl" runat="server" />
    </form>

    <script type="text/javascript">
        function toggleClausula(card) {
            card.classList.toggle('accepted');
            var badge = card.querySelector('.clause-check-badge');
            if (card.classList.contains('accepted')) {
                badge.textContent = 'Aceptado';
            } else {
                badge.textContent = 'Pendiente';
            }
            validarFormularioContrato();
        }

        function validarFormularioContrato() {
            var total = document.querySelectorAll('.clause-item').length;
            var aceptadas = document.querySelectorAll('.clause-item.accepted').length;
            var porcentaje = Math.round((aceptadas / total) * 100);

            var barra = document.getElementById('barraProgreso');
            var texto = document.getElementById('lblProgresoTexto');
            if (barra) barra.style.width = porcentaje + '%';
            if (texto) texto.textContent = aceptadas + ' de ' + total + ' aceptados';

            var chk = document.getElementById('<%= chkAceptoAcuerdo.ClientID %>');
            var btn = document.getElementById('<%= btnFirmarContrato.ClientID %>');

            if (btn && chk) {
                btn.disabled = !(aceptadas === total && chk.checked);
            }
        }

        window.onload = function () {
            validarFormularioContrato();
        };
    </script>
</body>
</html>