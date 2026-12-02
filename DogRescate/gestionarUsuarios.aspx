<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gestionarUsuarios.aspx.cs" Inherits="DogRescate.gestionarUsuarios" %>

<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Gestión de Usuarios</title>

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

        .main-content {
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
            max-width: 1120px;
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

        .search-box {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
        }

        .search-input-wrap {
            position: relative;
            flex-grow: 1;
            display: flex;
            align-items: center;
        }

        .search-icon-svg {
            position: absolute;
            left: 15px;
            color: #94a3b8;
            pointer-events: none;
        }

        .input-search {
            width: 100%;
            padding: 12px 16px 12px 42px;
            border: 1px solid #cbd5e1;
            border-radius: 12px;
            font-size: 14px;
            outline: none;
            background-color: #f8fafc;
            color: #0f172a;
            transition: all 0.2s ease;
        }

        .input-search:focus {
            background-color: #ffffff;
            border-color: #f26522;
            box-shadow: 0 0 0 3px rgba(242, 101, 34, 0.12);
        }

        .btn-search {
            background-color: #1e293b;
            color: #ffffff;
            border: none;
            padding: 12px 26px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .btn-search:hover {
            background-color: #f26522;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.25);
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
            padding: 14px 16px;
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            text-align: left;
            border-bottom: 2px solid #e2e8f0;
        }

        .custom-table td {
            padding: 14px 16px;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            text-align: left;
            font-size: 14px;
            color: #334155;
        }

        .custom-table tr:hover td {
            background-color: #fffaf7;
        }

        .custom-table tr:last-child td {
            border-bottom: none;
        }

        .img-avatar {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            object-fit: cover;
            display: block;
            border: 2px solid #fff3eb;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
        }

        .user-name-cell {
            font-weight: 700;
            color: #0f172a;
        }

        .badge-role {
            background-color: #f1f5f9;
            color: #475569;
            border: 1px solid #cbd5e1;
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
            letter-spacing: 0.4px;
            text-transform: uppercase;
        }

        .badge-admin {
            background-color: #fff3eb;
            color: #f26522;
            border-color: rgba(242, 101, 34, 0.35);
        }

        .actions-cell {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: nowrap;
        }

        .select-rol {
            padding: 7px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            outline: none;
            background-color: #f8fafc;
            cursor: pointer;
            transition: border-color 0.2s;
        }

        .select-rol:focus {
            border-color: #f26522;
            background-color: #ffffff;
        }

        .btn-guardar {
            background-color: #f26522;
            color: #ffffff;
            border: none;
            padding: 7px 14px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 12px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-guardar:hover {
            background-color: #e05411;
            box-shadow: 0 3px 8px rgba(242, 101, 34, 0.28);
        }

        .btn-eliminar {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 6px 13px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 12px;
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

        <div class="main-content">
            <div class="admin-card">

                <div class="module-header">
                    <div class="module-header-left">
                        <div class="module-icon-box">
                            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                <circle cx="9" cy="7" r="4"></circle>
                                <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                            </svg>
                        </div>
                        <div>
                            <span class="module-tag">Módulo Administrativo</span>
                            <h1 class="header-title">Gestión de Usuarios</h1>
                            <p class="header-sub">Administra cuentas registradas, permisos de acceso y roles del sistema.</p>
                        </div>
                    </div>

                    <asp:Button ID="btnVolver" runat="server" Text="← Volver al panel" CssClass="btn-back-top" OnClick="btnVolver_Click" />
                </div>

                <div class="search-box">
                    <div class="search-input-wrap">
                        <svg class="search-icon-svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <asp:TextBox ID="txtBuscar" runat="server" CssClass="input-search" Placeholder="Buscar por nombre, usuario o DNI..."></asp:TextBox>
                    </div>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn-search" OnClick="btnBuscar_Click" />
                </div>

                <!-- Tabla de Usuarios -->
                <div class="table-responsive-wrap">
                    <asp:GridView ID="gvUsuarios" runat="server" AutoGenerateColumns="False" 
                        CssClass="custom-table" GridLines="None"
                        OnRowDataBound="gvUsuarios_RowDataBound" 
                        OnRowCommand="gvUsuarios_RowCommand"
                        EmptyDataText="No se encontraron usuarios registrados.">
                        <Columns>
                            <asp:TemplateField HeaderText="Foto">
                                <ItemTemplate>
                                    <img src='<%# Eval("FotoUrl") %>' alt="Avatar" class="img-avatar" onerror="this.src='icon1.PNG';" />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Nombre">
                                <ItemTemplate>
                                    <span class="user-name-cell"><%# Eval("Nombre") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Usuario" HeaderText="Usuario" />
                            <asp:BoundField DataField="DNI" HeaderText="DNI" />

                            <asp:TemplateField HeaderText="Rol">
                                <ItemTemplate>
                                    <span class='<%# Eval("Rol").ToString().ToUpper() == "ADMIN" ? "badge-role badge-admin" : "badge-role" %>'>
                                        <%# Eval("Rol") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="FechaRegistro" HeaderText="Registro" />

                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <div class="actions-cell">
                                        <asp:DropDownList ID="ddlRol" runat="server" CssClass="select-rol">
                                            <asp:ListItem Text="Usuario" Value="usuario"></asp:ListItem>
                                            <asp:ListItem Text="Admin" Value="admin"></asp:ListItem>
                                        </asp:DropDownList>

                                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar" 
                                            CssClass="btn-guardar" CommandName="Guardar" 
                                            CommandArgument='<%# Eval("DNI") %>' />

                                        <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" 
                                            CssClass="btn-eliminar" CommandName="Eliminar" 
                                            CommandArgument='<%# Eval("DNI") %>'
                                            Visible='<%# Eval("EsActual").ToString() != "True" %>'
                                            OnClientClick="return confirm('¿Seguro que deseas eliminar este usuario?');" />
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