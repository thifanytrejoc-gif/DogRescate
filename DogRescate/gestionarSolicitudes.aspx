<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gestionarSolicitudes.aspx.cs" Inherits="DogRescate.gestionarSolicitudes" %>

<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Gestión de Solicitudes</title>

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
            max-width: 1260px;
            padding: 38px 40px;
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
        }

        .module-header {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            padding-bottom: 24px;
            margin-bottom: 26px;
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

        .adoptante-user {
            color: #64748b;
            font-size: 12px;
        }

        .mascota-nombre {
            font-weight: 700;
            color: #f26522;
        }

        .check-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 28px;
            height: 28px;
            border-radius: 8px;
        }

        .check-ok {
            background-color: #dcfce7;
            color: #16a34a;
            border: 1px solid #bbf7d0;
        }

        .check-wait {
            background-color: #fef3c7;
            color: #d97706;
            border: 1px solid #fde68a;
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

        .badge-pendiente {
            background-color: #fef3c7;
            color: #92400e;
            border: 1px solid #fde68a;
        }

        .badge-aprobado {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .badge-verificado {
            background-color: #e0f2fe;
            color: #075985;
            border: 1px solid #bae6fd;
        }

        .actions-stack {
            min-width: 155px;
        }

        .select-estado {
            padding: 6px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 12.5px;
            font-weight: 600;
            color: #334155;
            outline: none;
            background-color: #f8fafc;
            margin-bottom: 6px;
            display: block;
            width: 100%;
            cursor: pointer;
            transition: border-color 0.2s;
        }

        .select-estado:focus {
            border-color: #f26522;
            background-color: #ffffff;
        }

        .actions-buttons {
            display: flex;
            gap: 6px;
        }

        .btn-guardar {
            flex: 1;
            background-color: #f26522;
            color: #ffffff;
            border: none;
            padding: 6px 10px;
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

        .btn-eliminar {
            flex: 1;
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 5px 10px;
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
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                                <polyline points="9 15 11 17 15 13"></polyline>
                            </svg>
                        </div>
                        <div>
                            <span class="module-tag">Módulo Administrativo</span>
                            <h1 class="header-title">Gestión de Solicitudes de Adopción</h1>
                            <p class="header-sub">Evalúa postulaciones, verifica identidad y aprueba adopciones responsables.</p>
                        </div>
                    </div>

                    <asp:Button ID="btnVolver" runat="server" Text="← Volver al panel" CssClass="btn-back-top" OnClick="btnVolver_Click" />
                </div>

                <!-- Tabla de Solicitudes -->
                <div class="table-responsive-wrap">
                    <asp:GridView ID="gvSolicitudes" runat="server" AutoGenerateColumns="False" 
                        CssClass="custom-table" GridLines="None" Width="100%"
                        OnRowDataBound="gvSolicitudes_RowDataBound"
                        OnRowCommand="gvSolicitudes_RowCommand"
                        EmptyDataText="No hay solicitudes de adopción registradas en la base de datos.">
                        <Columns>
                            <asp:TemplateField HeaderText="#">
                                <ItemTemplate>
                                    <span class="num-codigo"><%# Eval("Codigo") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Adoptante">
                                <ItemTemplate>
                                    <span class="adoptante-nombre"><%# Eval("NombreAdoptante") %></span>
                                    <span class="adoptante-user"><%# Eval("UsuarioAdoptante") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="DNI" HeaderText="DNI" />

                            <asp:TemplateField HeaderText="Mascota">
                                <ItemTemplate>
                                    <span class="mascota-nombre"><%# Eval("NombreMascota") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Vivienda" HeaderText="Vivienda" />
                            <asp:BoundField DataField="HorasSolo" HeaderText="Horas solo" />

                            <asp:TemplateField HeaderText="Identidad">
                                <ItemTemplate>
                                    <%# Convert.ToBoolean(Eval("Identidad")) 
                                        ? "<span class='check-pill check-ok' title='Identidad Verificada'><svg width='15' height='15' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'><polyline points='20 6 9 17 4 12'></polyline></svg></span>" 
                                        : "<span class='check-pill check-wait' title='Pendiente de Verificación'><svg width='15' height='15' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'><circle cx='12' cy='12' r='10'></circle><polyline points='12 6 12 12 16 14'></polyline></svg></span>" %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Contrato">
                                <ItemTemplate>
                                    <%# Convert.ToBoolean(Eval("Contrato")) 
                                        ? "<span class='check-pill check-ok' title='Contrato Firmado'><svg width='15' height='15' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'><polyline points='20 6 9 17 4 12'></polyline></svg></span>" 
                                        : "<span class='check-pill check-wait' title='Pendiente de Firma'><svg width='15' height='15' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'><circle cx='12' cy='12' r='10'></circle><polyline points='12 6 12 12 16 14'></polyline></svg></span>" %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Estado">
                                <ItemTemplate>
                                    <asp:Label ID="lblEstado" runat="server" 
                                        Text='<%# Eval("Estado") %>' 
                                        CssClass='<%# GetCssEstado(Eval("Estado").ToString()) %>'>
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Fecha" HeaderText="Fecha" />

                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <div class="actions-stack">
                                        <asp:DropDownList ID="ddlEstado" runat="server" CssClass="select-estado">
                                            <asp:ListItem Text="Pendiente de Escaneo" Value="Pendiente de Escaneo"></asp:ListItem>
                                            <asp:ListItem Text="Verificado" Value="Verificado"></asp:ListItem>
                                            <asp:ListItem Text="Aprobado" Value="Aprobado"></asp:ListItem>
                                        </asp:DropDownList>

                                        <div class="actions-buttons">
                                            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" 
                                                CssClass="btn-guardar" CommandName="Guardar" 
                                                CommandArgument='<%# Eval("Id") %>' />

                                            <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" 
                                                CssClass="btn-eliminar" CommandName="Eliminar" 
                                                CommandArgument='<%# Eval("Id") %>'
                                                OnClientClick="return confirm('¿Seguro que deseas eliminar esta solicitud de la base de datos?');" />
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

            </div>
        </div>

        <uc:Footer ID="FooterControl" runat="server" />

    </form>
</body>
</html>