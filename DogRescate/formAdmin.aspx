<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="formAdmin.aspx.cs" Inherits="DogRescate.formAdmin" %>

<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Panel de Administración</title>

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
            color: #1e293b;
        }

        #form1 {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            width: 100%;
        }

        
        .admin-container {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 135px 20px 70px 20px;
            box-sizing: border-box;
            width: 100%;
            background: 
                linear-gradient(135deg, rgba(17, 24, 39, 0.86) 0%, rgba(30, 41, 59, 0.80) 50%, rgba(242, 101, 34, 0.35) 100%),
                url('https://images.unsplash.com/photo-1548199973-03cce0bbc87b?auto=format&fit=crop&w=1920&q=80') center/cover no-repeat fixed;
        }

        .card-panel {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            width: 100%;
            max-width: 880px;
            padding: 44px 48px;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.45);
            border: 1px solid rgba(255, 255, 255, 0.6);
            box-sizing: border-box;
        }

        .panel-header {
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            margin-bottom: 36px;
            padding-bottom: 24px;
            border-bottom: 1px solid #e2e8f0;
        }

        .role-badge {
            display: inline-block;
            background-color: rgba(242, 101, 34, 0.12);
            color: #e05411;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            padding: 6px 14px;
            border-radius: 999px;
            margin-bottom: 12px;
        }

        .titulo {
            font-size: 30px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 8px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            letter-spacing: -0.5px;
        }

        .sub {
            font-size: 15px;
            color: #64748b;
            margin: 0;
        }

        .modules-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
        }

        @media (max-width: 720px) {
            .modules-grid {
                grid-template-columns: 1fr;
            }
            .card-panel {
                padding: 30px 22px;
            }
        }

        .module-card {
            display: flex;
            align-items: center;
            gap: 16px;
            background-color: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px 22px;
            text-decoration: none !important;
            color: #1e293b !important;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
            position: relative;
            overflow: hidden;
        }

        .module-card::before {
            content: "";
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 4px;
            background-color: #f26522;
            opacity: 0;
            transition: opacity 0.25s ease;
        }

        .module-card:hover {
            transform: translateY(-3px);
            border-color: rgba(242, 101, 34, 0.45);
            box-shadow: 0 12px 24px -8px rgba(242, 101, 34, 0.22);
            background-color: #fffaf7;
        }

        .module-card:hover::before {
            opacity: 1;
        }

        .module-card-wide {
            grid-column: 1 / -1;
            background: linear-gradient(135deg, #fffaf7 0%, #ffffff 100%);
            border-color: rgba(242, 101, 34, 0.28);
        }

        .icon-box {
            width: 48px;
            height: 48px;
            min-width: 48px;
            border-radius: 12px;
            background-color: rgba(242, 101, 34, 0.1);
            color: #f26522;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.25s ease;
        }

        .module-card:hover .icon-box {
            background-color: #f26522;
            color: #ffffff;
        }

        .module-info {
            flex: 1;
            text-align: left;
        }

        .module-title {
            display: block;
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 3px;
        }

        .module-desc {
            display: block;
            font-size: 12.5px;
            color: #64748b;
            line-height: 1.35;
        }

        .arrow-icon {
            color: #cbd5e1;
            transition: transform 0.25s ease, color 0.25s ease;
        }

        .module-card:hover .arrow-icon {
            color: #f26522;
            transform: translateX(4px);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <uc:Header ID="HeaderControl" runat="server" />

        <div class="admin-container">
            <div class="card-panel">
                
                <div class="panel-header">
                    <span class="role-badge">Centro de Control Administrativo</span>
                    <h1 class="titulo">
                        <span>Hola, admin</span> 
                        <asp:Image ID="Image1" runat="server" Height="29px" ImageUrl="~/mano.PNG" Width="40px" />
                    </h1>
                    <p class="sub">Selecciona un módulo para administrar el refugio, historial clínico y adopciones.</p>
                </div>

                <div class="modules-grid">

                    <!-- 1. Gestionar Usuarios -->
                    <asp:LinkButton ID="btnGestionarUsuarios" runat="server" CssClass="module-card" OnClick="btnGestionarUsuarios_Click">
                        <div class="icon-box">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                <circle cx="9" cy="7" r="4"></circle>
                                <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                            </svg>
                        </div>
                        <div class="module-info">
                            <span class="module-title">Gestionar Usuarios</span>
                            <span class="module-desc">Control de cuentas, roles y registros faciales.</span>
                        </div>
                        <svg class="arrow-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </asp:LinkButton>

                    <!-- 2. Gestionar Solicitudes -->
                    <asp:LinkButton ID="btnGestionarSolicitudes" runat="server" CssClass="module-card" OnClick="btnGestionarSolicitudes_Click">
                        <div class="icon-box">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                                <polyline points="9 15 11 17 15 13"></polyline>
                            </svg>
                        </div>
                        <div class="module-info">
                            <span class="module-title">Gestionar Solicitudes</span>
                            <span class="module-desc">Evaluar y aprobar postulaciones de adoptantes.</span>
                        </div>
                        <svg class="arrow-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </asp:LinkButton>

                    <!-- 3. Registrar Nueva Mascota -->
                    <asp:LinkButton ID="btnRegistrarMascota" runat="server" CssClass="module-card" OnClick="btnRegistrarMascota_Click">
                        <div class="icon-box">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10"></circle>
                                <line x1="12" y1="8" x2="12" y2="16"></line>
                                <line x1="8" y1="12" x2="16" y2="12"></line>
                            </svg>
                        </div>
                        <div class="module-info">
                            <span class="module-title">Registrar Nueva Mascota</span>
                            <span class="module-desc">Publicar nuevos rescatados en el catálogo.</span>
                        </div>
                        <svg class="arrow-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </asp:LinkButton>

                    <!-- Gestionar Rescates -->
                    <a href="gestionarRescates.aspx" class="module-card">

                        <div class="icon-box">
                            <svg width="24" height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round">
                                <circle cx="11" cy="11" r="8"></circle>
                                <path d="m21 21-4.35-4.35"></path>
                            </svg>
                        </div>

                        <div class="module-info">
                            <span class="module-title">Gestionar Rescates
                            </span>
                            <span class="module-desc">Registrar, consultar y administrar solicitudes de rescate.</span>
                        </div>

                        <svg class="arrow-icon"
                            width="20" height="20"
                            viewBox="0 0 24 24"
                            fill="none"
                            stroke="currentColor"
                            stroke-width="2"
                            stroke-linecap="round"
                            stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>

                    </a>

                    <!-- 4. Historial Médico -->
                    <asp:LinkButton ID="btnHistorialMedico" runat="server" CssClass="module-card" OnClick="btnHistorialMedico_Click">
                        <div class="icon-box">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                            </svg>
                        </div>
                        <div class="module-info">
                            <span class="module-title">Historial Médico</span>
                            <span class="module-desc">Vacunas, controles clínicos y fichas en PDF.</span>
                        </div>
                        <svg class="arrow-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </asp:LinkButton>

                    <!-- 5. Adopciones y Seguimiento (30 días) -->
                    <asp:LinkButton ID="btnGestionarAdopciones" runat="server" CssClass="module-card module-card-wide" OnClick="btnGestionarAdopciones_Click">
                        <div class="icon-box">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                                <polyline points="9 12 11 14 15 10"></polyline>
                            </svg>
                        </div>
                        <div class="module-info">
                            <span class="module-title">Adopciones y Seguimiento Post-Adopción</span>
                            <span class="module-desc">Contratos PDF, control de compromiso de 30 días y revisión de evidencias fotográficas.</span>
                        </div>
                        <svg class="arrow-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </asp:LinkButton>

                </div>

            </div>
        </div>

        <uc:Footer ID="FooterControl" runat="server" />

    </form>
</body>
</html>