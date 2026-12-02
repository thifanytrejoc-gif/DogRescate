<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gestionarRescates.aspx.cs" Inherits="DogRescate.gestionarRescates" %>
<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Gestión de Rescates</title>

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
            background-color: #f1f5f9 !important;
            color: #1e293b !important;
        }

        #form1 {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            width: 100%;
        }

        .contenido-rescates {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding: 130px 20px 70px 20px;
            box-sizing: border-box;
            width: 100%;
        }

        .admin-card {
            background-color: #ffffff;
            width: 100%;
            max-width: 1240px;
            padding: 38px 42px;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.06);
            border: 1px solid #e2e8f0;
            box-sizing: border-box;
        }

        @media (max-width: 768px) {
            .admin-card {
                padding: 26px 18px;
                border-radius: 18px;
            }
            .detalle-grid {
                grid-template-columns: 1fr !important;
            }
        }

        .module-header {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            padding-bottom: 24px;
            margin-bottom: 28px;
            border-bottom: 1px solid #e2e8f0;
        }

        .module-header-left {
            display: flex;
            align-items: center;
            gap: 16px;
            text-align: left;
        }

        .module-icon-box {
            width: 52px;
            height: 52px;
            min-width: 52px;
            border-radius: 14px;
            background-color: #fff3eb;
            color: #f26522;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(242, 101, 34, 0.18);
        }

        .module-tag {
            display: inline-block;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #f26522;
            margin-bottom: 3px;
        }

        .titulo-rescates {
            color: #0f172a !important;
            font-size: 25px;
            font-weight: 800;
            margin: 0;
            letter-spacing: -0.4px;
            line-height: 1.2;
        }

        .subtitulo-rescates {
            color: #64748b !important;
            font-size: 13.5px;
            margin: 3px 0 0 0;
        }

        .btn-back-top {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background-color: #f8fafc;
            color: #475569;
            border: 1px solid #e2e8f0;
            padding: 10px 18px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 13.5px;
            cursor: pointer;
            transition: all 0.2s ease;
            text-decoration: none;
        }

        .btn-back-top:hover {
            background-color: #fff3eb;
            color: #f26522;
            border-color: rgba(242, 101, 34, 0.35);
        }

        .contenedor-tabla {
            width: 100%;
            overflow-x: auto;
            border-radius: 16px;
            border: 1px solid #e2e8f0;
            background: #ffffff;
        }

        .tabla-rescates {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            margin: 0;
        }

        .tabla-rescates th {
            background-color: #f8fafc;
            color: #475569;
            padding: 14px 14px;
            font-weight: 700;
            font-size: 11.5px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            text-align: left;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }

        .tabla-rescates td {
            padding: 14px 14px;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            text-align: left;
            font-size: 13.5px;
            color: #334155;
        }

        .tabla-rescates tr:hover td {
            background-color: #fffaf7;
        }

        .tabla-rescates tr:last-child td {
            border-bottom: none;
        }

        .id-pill {
            font-weight: 700;
            color: #0f172a;
            background-color: #f1f5f9;
            padding: 4px 9px;
            border-radius: 8px;
            font-size: 12px;
            display: inline-block;
        }

        .reportante-cell {
            font-weight: 700;
            color: #0f172a;
        }

        .estado {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.3px;
            white-space: nowrap;
        }

        .estado-pendiente {
            background-color: #fef3c7;
            color: #92400e;
            border: 1px solid #fde68a;
        }

        .estado-aprobado {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .estado-rechazado {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }

        .estado-otro {
            background-color: #e0f2fe;
            color: #075985;
            border: 1px solid #bae6fd;
        }

        .btn-revisar {
            background-color: #fff3eb;
            color: #f26522;
            border: 1px solid rgba(242, 101, 34, 0.35);
            border-radius: 10px;
            padding: 7px 15px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .btn-revisar:hover {
            background-color: #f26522;
            color: #ffffff;
            box-shadow: 0 3px 10px rgba(242, 101, 34, 0.25);
        }

        .detalle-rescate {
            margin-top: 30px;
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 28px 30px;
            box-sizing: border-box;
            text-align: left;
        }

        .detalle-header {
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 16px;
            margin-bottom: 22px;
            border-bottom: 1px solid #e2e8f0;
        }

        .detalle-icon-mini {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background-color: #fff3eb;
            color: #f26522;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(242, 101, 34, 0.2);
        }

        .detalle-rescate h2 {
            color: #0f172a;
            font-size: 19px;
            font-weight: 800;
            margin: 0;
        }

        .detalle-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 14px;
        }

        @media (max-width: 992px) {
            .detalle-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        .dato {
            background-color: #ffffff;
            padding: 14px 16px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            overflow-wrap: anywhere;
        }

        .dato-full {
            grid-column: 1 / -1;
        }

        .dato strong {
            display: block;
            color: #64748b;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 5px;
        }

        .dato span {
            color: #0f172a;
            font-size: 14px;
            font-weight: 600;
        }

        .foto-box {
            margin-top: 18px;
            background-color: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 18px;
        }

        .foto-box-label {
            display: block;
            color: #64748b;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 10px;
        }

        .foto-rescate {
            max-width: 280px;
            max-height: 280px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid #fff3eb;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            display: block;
        }

        .acciones-detalle {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            flex-wrap: wrap;
            margin-top: 24px;
            padding-top: 20px;
            border-top: 1px solid #e2e8f0;
        }

        .boton-accion {
            height: 42px;
            border: none;
            color: #ffffff;
            padding: 0 20px;
            border-radius: 12px;
            font-size: 12.5px;
            font-weight: 700;
            letter-spacing: 0.3px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-aprobar {
            background-color: #16a34a;
        }
        .btn-aprobar:hover {
            background-color: #15803d;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.25);
        }

        .btn-registrar-adop {
            background-color: #f26522;
        }
        .btn-registrar-adop:hover {
            background-color: #e05411;
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.28);
        }

        .btn-rechazar {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }
        .btn-rechazar:hover {
            background-color: #dc2626;
            color: #ffffff;
            border-color: #dc2626;
        }

        .btn-cerrar {
            background-color: #ffffff;
            color: #475569;
            border: 1px solid #cbd5e1;
        }
        .btn-cerrar:hover {
            background-color: #f1f5f9;
            color: #0f172a;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <uc:Header ID="HeaderControl" runat="server" />

    <main class="contenido-rescates">
        <div class="admin-card">

            <div class="module-header">
                <div class="module-header-left">
                    <div class="module-icon-box">
                        <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                    </div>
                    <div>
                        <span class="module-tag">Módulo de Rescates</span>
                        <h1 class="titulo-rescates">Gestión de Reportes de Mascotas</h1>
                        <p class="subtitulo-rescates">Revisa y administra los reportes de rescate enviados por la comunidad.</p>
                    </div>
                </div>

                <asp:Button
                    ID="btnVolver"
                    runat="server"
                    Text="← Volver al panel"
                    CssClass="btn-back-top"
                    OnClick="btnVolver_Click" />
            </div>

            <!-- Tabla de Reportes -->
            <div class="contenedor-tabla">
                <asp:GridView
                    ID="gvRescates"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="tabla-rescates"
                    GridLines="None"
                    OnRowCommand="gvRescates_RowCommand"
                    EmptyDataText="Todavía no hay reportes registrados.">

                    <Columns>
                        <asp:TemplateField HeaderText="ID">
                            <ItemTemplate>
                                <span class="id-pill">#<%# Eval("Id") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Reportante">
                            <ItemTemplate>
                                <span class="reportante-cell"><%# Eval("NombreReportante") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Telefono" HeaderText="Teléfono" />
                        <asp:BoundField DataField="Distrito" HeaderText="Distrito" />
                        <asp:BoundField DataField="Raza" HeaderText="Raza" />
                        <asp:BoundField DataField="FechaTexto" HeaderText="Fecha" />

                        <asp:TemplateField HeaderText="Estado">
                            <ItemTemplate>
                                <span class='estado <%# ObtenerClaseEstado(Eval("Estado")) %>'>
                                    <%#: Eval("Estado") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Acciones">
                            <ItemTemplate>
                                <asp:Button
                                    ID="btnRevisar"
                                    runat="server"
                                    Text="Revisar caso"
                                    CssClass="btn-revisar"
                                    CommandName="Revisar"
                                    CommandArgument='<%# Eval("Id") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <!-- Panel de Detalle del Reporte Seleccionado -->
            <asp:Panel
                ID="pnlDetalle"
                runat="server"
                CssClass="detalle-rescate"
                Visible="false">

                <div class="detalle-header">
                    <div class="detalle-icon-mini">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                            <polyline points="14 2 14 8 20 8"></polyline>
                            <line x1="16" y1="13" x2="8" y2="13"></line>
                            <line x1="16" y1="17" x2="8" y2="17"></line>
                        </svg>
                    </div>
                    <h2>Detalle del reporte #<asp:Label ID="lblId" runat="server" /></h2>
                </div>

                <div class="detalle-grid">
                    <div class="dato">
                        <strong>Nombre del reportante</strong>
                        <asp:Label ID="lblNombre" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Teléfono</strong>
                        <asp:Label ID="lblTelefono" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Distrito</strong>
                        <asp:Label ID="lblDistrito" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Ubicación exacta</strong>
                        <asp:Label ID="lblUbicacion" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Raza</strong>
                        <asp:Label ID="lblRaza" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Edad aproximada</strong>
                        <asp:Label ID="lblEdad" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Tamaño</strong>
                        <asp:Label ID="lblTamano" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Género</strong>
                        <asp:Label ID="lblGenero" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Condición del animal</strong>
                        <asp:Label ID="lblCondicion" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Fecha del reporte</strong>
                        <asp:Label ID="lblFecha" runat="server" />
                    </div>

                    <div class="dato">
                        <strong>Estado</strong>
                        <asp:Label ID="lblEstado" runat="server" />
                    </div>

                    <div class="dato dato-full">
                        <strong>Descripción</strong>
                        <asp:Label ID="lblDescripcion" runat="server" />
                    </div>
                </div>

                <div class="foto-box">
                    <span class="foto-box-label">Fotografía de la mascota</span>

                    <asp:Image
                        ID="imgMascota"
                        runat="server"
                        CssClass="foto-rescate"
                        Visible="false"
                        AlternateText="Foto de la mascota reportada" />

                    <asp:Label
                        ID="lblSinFoto"
                        runat="server"
                        Text="El usuario no adjuntó una fotografía."
                        ForeColor="#64748b" />
                </div>

                <div class="acciones-detalle">
                    <asp:Button
                        ID="btnAprobar"
                        runat="server"
                        Text="APROBAR REPORTE"
                        CssClass="boton-accion btn-aprobar"
                        OnClick="btnAprobar_Click"
                        OnClientClick="return confirm('¿Deseas aprobar este reporte?');" />

                    <asp:Button
                        ID="btnRechazar"
                        runat="server"
                        Text="RECHAZAR REPORTE"
                        CssClass="boton-accion btn-rechazar"
                        OnClick="btnRechazar_Click"
                        OnClientClick="return confirm('¿Deseas rechazar este reporte?');" />

                    <asp:Button
                        ID="btnRegistrarAdopcion"
                        runat="server"
                        Text="REGISTRAR PARA ADOPCIÓN"
                        CssClass="boton-accion btn-registrar-adop"
                        Visible="false"
                        OnClick="btnRegistrarAdopcion_Click" />

                    <asp:Button
                        ID="btnCerrar"
                        runat="server"
                        Text="CERRAR"
                        CssClass="boton-accion btn-cerrar"
                        OnClick="btnCerrar_Click" />
                </div>

            </asp:Panel>

        </div>
    </main>

    <uc:Footer ID="FooterControl" runat="server" />

</form>
</body>
</html>