<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gestionarAdopciones.aspx.cs" Inherits="DogRescate.gestionarAdopciones" %>

<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Gestión de Adopciones</title>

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
            background-color: #f1f5f9;
            color: #1e293b;
        }

        #form1 {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            width: 100%;
        }

        .main-wrapper {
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
            max-width: 1280px;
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
            .form-row-flex {
                flex-direction: column;
                align-items: stretch !important;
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

        .header-title {
            color: #0f172a;
            font-size: 25px;
            font-weight: 800;
            margin: 0;
            letter-spacing: -0.4px;
            line-height: 1.2;
        }

        .header-sub {
            color: #64748b;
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

        .form-section-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 24px 26px;
            margin-bottom: 26px;
            text-align: left;
        }

        .section-subtitle {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #0f172a;
            font-size: 15px;
            font-weight: 700;
            margin: 0 0 16px 0;
        }

        .section-subtitle svg {
            color: #f26522;
        }

        .form-row-flex {
            display: flex;
            align-items: flex-end;
            gap: 16px;
        }

        .form-group-flex {
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .form-group-flex-lg {
            flex: 1.4;
        }

        .form-label {
            font-size: 12.5px;
            font-weight: 700;
            color: #475569;
            margin-bottom: 6px;
            letter-spacing: 0.2px;
        }

        .form-control {
            height: 44px !important;
            padding: 9px 14px !important;
            border: 1px solid #cbd5e1 !important;
            border-radius: 12px !important;
            font-size: 14px !important;
            line-height: 1.4 !important;
            outline: none !important;
            box-sizing: border-box !important;
            width: 100% !important;
            background-color: #ffffff !important;
            color: #0f172a !important;
            transition: all 0.2s ease !important;
        }

        .form-control:focus {
            border-color: #f26522 !important;
            box-shadow: 0 0 0 3px rgba(242, 101, 34, 0.12) !important;
        }

        .btn-ins {
            height: 44px;
            background-color: #16a34a;
            color: #ffffff;
            border: none;
            padding: 0 22px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s ease;
            white-space: nowrap;
            letter-spacing: 0.3px;
        }

        .btn-ins:hover {
            background-color: #15803d;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.25);
        }

        .search-box {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
            margin-bottom: 22px;
        }

        .search-input-wrap {
            position: relative;
            flex-grow: 1;
            min-width: 260px;
            display: flex;
            align-items: center;
        }

        .search-icon-svg {
            position: absolute;
            left: 15px;
            color: #94a3b8;
            pointer-events: none;
            z-index: 2;
        }

        .input-search {
            width: 100% !important;
            height: 44px !important;
            padding: 10px 16px 10px 42px !important;
            border: 1px solid #cbd5e1 !important;
            border-radius: 12px !important;
            font-size: 14px !important;
            outline: none !important;
            background-color: #f8fafc !important;
            color: #0f172a !important;
            transition: all 0.2s ease !important;
        }

        .input-search:focus {
            background-color: #ffffff !important;
            border-color: #f26522 !important;
            box-shadow: 0 0 0 3px rgba(242, 101, 34, 0.12) !important;
        }

        .btn-bus {
            height: 44px;
            background-color: #1e293b;
            color: #ffffff;
            border: none;
            padding: 0 24px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 13.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-bus:hover {
            background-color: #f26522;
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.25);
        }

        .btn-lim {
            height: 44px;
            background-color: #ffffff;
            color: #475569;
            border: 1px solid #cbd5e1;
            padding: 0 20px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 13.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-lim:hover {
            background-color: #f1f5f9;
            color: #0f172a;
        }

        .table-responsive-wrap {
            width: 100%;
            overflow-x: auto;
            border-radius: 16px;
            border: 1px solid #e2e8f0;
        }

        .custom-table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            margin: 0;
        }

        .custom-table th {
            background-color: #f8fafc;
            color: #475569;
            padding: 14px 12px;
            font-weight: 700;
            font-size: 11.5px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            text-align: left;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }

        .custom-table td {
            padding: 14px 12px;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            text-align: left;
            font-size: 13.5px;
            color: #334155;
        }

        .custom-table tr:hover td {
            background-color: #fffaf7;
        }

        .custom-table tr:last-child td {
            border-bottom: none;
        }

        .num-codigo {
            font-weight: 700;
            color: #0f172a;
            background-color: #f1f5f9;
            padding: 4px 9px;
            border-radius: 8px;
            font-size: 12px;
            display: inline-block;
            white-space: nowrap;
        }

        .adoptante-nombre {
            font-weight: 700;
            color: #0f172a;
            display: block;
            line-height: 1.3;
        }

        .adoptante-meta {
            color: #64748b;
            font-size: 12px;
            display: block;
            line-height: 1.4;
        }

        .mascota-nombre {
            font-weight: 700;
            color: #f26522;
        }

        .badge-pendiente-rev {
            background-color: #fef3c7;
            color: #92400e;
            border: 1px solid #fde68a;
            padding: 2px 9px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
            margin-top: 4px;
        }

        .badge-estado {
            padding: 5px 12px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
            letter-spacing: 0.3px;
            white-space: nowrap;
        }

        .badge-activo {
            background-color: #e0f2fe;
            color: #075985;
            border: 1px solid #bae6fd;
        }

        .badge-completado {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .badge-incumplido {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }

        .select-estado {
            padding: 6px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 12.5px;
            font-weight: 600;
            color: #334155;
            background-color: #f8fafc;
            margin-bottom: 6px;
            display: block;
            width: 100%;
            min-width: 125px;
            cursor: pointer;
            outline: none;
        }

        .select-estado:focus {
            border-color: #f26522;
            background-color: #ffffff;
        }

        .btn-guardar {
            background-color: #f26522;
            color: #ffffff;
            border: none;
            padding: 6px 12px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 11.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-guardar:hover {
            background-color: #e05411;
            box-shadow: 0 3px 8px rgba(242, 101, 34, 0.28);
        }

        .btn-pdf {
            background-color: #1e293b;
            color: #ffffff !important;
            border: none;
            padding: 6px 12px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 11.5px;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 6px;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .btn-pdf:hover {
            background-color: #0284c7;
        }

        .btn-fotos {
            background-color: #fff3eb;
            color: #f26522;
            border: 1px solid rgba(242, 101, 34, 0.35);
            padding: 5px 11px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 11.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-fotos:hover {
            background-color: #f26522;
            color: #ffffff;
        }

        .btn-eliminar {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 5px 11px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 11.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-eliminar:hover {
            background-color: #dc2626;
            color: #ffffff;
            border-color: #dc2626;
        }

        .panel-evidencias {
            background-color: #f8fafc;
            border-radius: 20px;
            padding: 26px 28px;
            border: 1px solid #e2e8f0;
            margin-top: 30px;
            text-align: left;
        }

        .panel-evidencias-header {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 18px;
            padding-bottom: 14px;
            border-bottom: 1px solid #e2e8f0;
        }

        .panel-evidencias-title {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #0f172a;
            font-weight: 800;
            font-size: 17px;
            margin: 0;
        }

        .panel-evidencias-title svg {
            color: #f26522;
        }

        .img-evidencia {
            width: 82px;
            height: 82px;
            object-fit: cover;
            border-radius: 12px;
            border: 2px solid #ffffff;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
            transition: transform 0.2s ease;
        }

        .img-evidencia:hover {
            transform: scale(1.05);
        }

        .input-obs-admin {
            height: 36px !important;
            padding: 6px 10px !important;
            border-radius: 9px !important;
            font-size: 12.5px !important;
            margin-bottom: 6px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="HeaderControl" runat="server" />

        <div class="main-wrapper">
            <div class="admin-card">

                <div class="module-header">
                    <div class="module-header-left">
                        <div class="module-icon-box">
                            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                                <polyline points="9 12 11 14 15 10"></polyline>
                            </svg>
                        </div>
                        <div>
                            <span class="module-tag">Módulo de Seguimiento</span>
                            <h1 class="header-title">Gestión de Adopciones y Seguimiento (30 Días)</h1>
                            <p class="header-sub">Control de contratos PDF, compromiso de 30 días y revisión de evidencias fotográficas.</p>
                        </div>
                    </div>

                    <asp:Button ID="btnVolver" runat="server" Text="← Volver al panel" CssClass="btn-back-top" OnClick="btnVolver_Click" />
                </div>

                <div class="form-section-box">
                    <h5 class="section-subtitle">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"></circle>
                            <line x1="12" y1="8" x2="12" y2="16"></line>
                            <line x1="8" y1="12" x2="16" y2="12"></line>
                        </svg>
                        <span>Registrar Nueva Adopción</span>
                    </h5>
                    <div class="form-row-flex">
                        <div class="form-group-flex form-group-flex-lg">
                            <label class="form-label">Solicitud del Adoptante</label>
                            <asp:DropDownList ID="ddlSolicitudes" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div class="form-group-flex">
                            <label class="form-label">Mascota Asignada</label>
                            <asp:DropDownList ID="ddlMascotasAdop" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div>
                            <asp:Button ID="btnRegistrarAdopcion" runat="server" Text="INSERTAR Y GENERAR PDF"
                                CssClass="btn-ins" OnClick="btnRegistrarAdopcion_Click" />
                        </div>
                    </div>
                </div>

                <div class="search-box">
                    <div class="search-input-wrap">
                        <svg class="search-icon-svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <asp:TextBox ID="txtBuscar" runat="server" CssClass="input-search" placeholder="Buscar por código (ADP-0001), adoptante, DNI o mascota..."></asp:TextBox>
                    </div>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn-bus" OnClick="btnBuscar_Click" />
                    <asp:Button ID="btnMostrarTodos" runat="server" Text="Ver todos" CssClass="btn-lim" OnClick="btnMostrarTodos_Click" />
                </div>

                <div class="table-responsive-wrap">
                    <asp:GridView ID="gvAdopciones" runat="server" AutoGenerateColumns="False"
                        CssClass="custom-table" GridLines="None" Width="100%"
                        OnRowDataBound="gvAdopciones_RowDataBound"
                        OnRowCommand="gvAdopciones_RowCommand"
                        EmptyDataText="Aún no hay adopciones concretadas en la base de datos.">
                        <Columns>
                            <asp:TemplateField HeaderText="Código">
                                <ItemTemplate>
                                    <span class="num-codigo"><%# Eval("CodigoAdopcion") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Adoptante">
                                <ItemTemplate>
                                    <span class="adoptante-nombre"><%# Eval("NombreAdoptante") %></span>
                                    <span class="adoptante-meta">DNI: <%# Eval("DniSolicitante") %> &middot; <%# Eval("Telefono") %></span>
                                    <span class="adoptante-meta"><%# Eval("CorreoElectronico") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Mascota">
                                <ItemTemplate>
                                    <span class="mascota-nombre"><%# Eval("NombreMascota") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="FechaAdopcion" HeaderText="Fecha Adopción" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="FechaFinSeguimiento" HeaderText="Fin Compromiso (30d)" DataFormatString="{0:dd/MM/yyyy}" />

                            <asp:TemplateField HeaderText="Reportes (1 Mes)">
                                <ItemTemplate>
                                    <span style="font-weight:600;"><%# Eval("TotalReportes") %> enviados</span><br />
                                    <%# Convert.ToInt32(Eval("PendientesRevision")) > 0 
                                        ? $"<span class='badge-pendiente-rev'>{Eval("PendientesRevision")} por revisar</span>" 
                                        : "" %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Estado">
                                <ItemTemplate>
                                    <asp:Label ID="lblEstadoSeg" runat="server"
                                        Text='<%# Eval("EstadoSeguimiento") %>'
                                        CssClass='<%# GetCssEstadoSeguimiento(Eval("EstadoSeguimiento").ToString()) %>'>
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actualizar Estado">
                                <ItemTemplate>
                                    <asp:DropDownList ID="ddlEstadoSeg" runat="server" CssClass="select-estado">
                                        <asp:ListItem Text="Activo" Value="Activo"></asp:ListItem>
                                        <asp:ListItem Text="Completado" Value="Completado"></asp:ListItem>
                                        <asp:ListItem Text="Incumplido" Value="Incumplido"></asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:Button ID="btnGuardarSeg" runat="server" Text="Guardar"
                                        CssClass="btn-guardar" CommandName="GuardarEstado"
                                        CommandArgument='<%# Eval("Id") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:HyperLink ID="hlContratoPdf" runat="server" Text="Contrato PDF" Target="_blank"
                                        CssClass="btn-pdf"
                                        Visible='<%# Eval("PdfConstanciaRuta") != null && !string.IsNullOrEmpty(Eval("PdfConstanciaRuta").ToString()) %>'
                                        NavigateUrl='<%# Eval("PdfConstanciaRuta") != null ? ResolveUrl(Eval("PdfConstanciaRuta").ToString()) : "#" %>'>
                                    </asp:HyperLink><br />

                                    <div style="display:flex; gap:5px; flex-wrap:nowrap;">
                                        <asp:Button ID="btnVerEvidencias" runat="server" Text="Ver Fotos"
                                            CssClass="btn-fotos" CommandName="VerEvidencias"
                                            CommandArgument='<%# Eval("Id") %>' />

                                        <asp:Button ID="btnEliminar" runat="server" Text="Eliminar"
                                            CssClass="btn-eliminar" CommandName="Eliminar"
                                            CommandArgument='<%# Eval("Id") %>'
                                            OnClientClick="return confirm('¿Seguro que deseas eliminar este registro de adopción?');" />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <asp:Panel ID="pnlEvidencias" runat="server" Visible="false" CssClass="panel-evidencias">
                    <div class="panel-evidencias-header">
                        <h4 class="panel-evidencias-title">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z"></path>
                                <circle cx="12" cy="13" r="4"></circle>
                            </svg>
                            <span>Evidencias de Salud y Seguimiento Post-Adopción</span>
                        </h4>
                        <asp:Button ID="btnCerrarEvidencias" runat="server" Text="Cerrar panel" CssClass="btn-eliminar" OnClick="btnCerrarEvidencias_Click" />
                    </div>

                    <div class="table-responsive-wrap">
                        <asp:GridView ID="gvEvidencias" runat="server" AutoGenerateColumns="False"
                            CssClass="custom-table" GridLines="None" Width="100%"
                            OnRowCommand="gvEvidencias_RowCommand"
                            EmptyDataText="El adoptante aún no ha subido fotos ni testimonios.">
                            <Columns>
                                <asp:BoundField DataField="FechaEnvio" HeaderText="Fecha Envío" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                                <asp:TemplateField HeaderText="Foto Actual">
                                    <ItemTemplate>
                                        <a href='<%# ResolveUrl(Eval("FotoRuta").ToString()) %>' target="_blank">
                                            <img src='<%# ResolveUrl(Eval("FotoRuta").ToString()) %>' class="img-evidencia" alt="Evidencia" />
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Testimonio" HeaderText="Testimonio del Adoptante" />
                                <asp:BoundField DataField="EstadoRevision" HeaderText="Estado" />
                                <asp:TemplateField HeaderText="Validación Admin">
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtObsAdmin" runat="server" Text='<%# Eval("ObservacionAdmin") %>'
                                            CssClass="form-control input-obs-admin" placeholder="Comentario para el caso..."></asp:TextBox>
                                        <asp:Button ID="btnRevisado" runat="server" Text="Marcar Revisado"
                                            CommandName="Revisar" CommandArgument='<%# Eval("Id") %>' CssClass="btn-guardar" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </asp:Panel>

            </div>
        </div>

        <uc:Footer ID="FooterControl" runat="server" />
    </form>
</body>
</html>