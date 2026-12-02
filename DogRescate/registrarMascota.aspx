<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registrarMascota.aspx.cs" Inherits="Proyecto.registrarMascota" %>
<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Registrar Mascota</title>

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
            max-width: 1160px;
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
            .form-row {
                flex-direction: column;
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
            padding: 26px 28px;
            margin-bottom: 30px;
        }

        .form-row {
            display: flex;
            gap: 16px;
            margin-bottom: 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            flex: 1;
            position: relative;
        }

        .form-group label {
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

        textarea.form-control {
            height: auto !important;
            min-height: 86px !important;
            resize: vertical;
        }

        .form-control:focus {
            border-color: #f26522 !important;
            box-shadow: 0 0 0 3px rgba(242, 101, 34, 0.12) !important;
        }

        .val-star {
            color: #dc2626;
            font-weight: 700;
            margin-left: 3px;
        }

        .crud-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 22px;
            padding-top: 18px;
            border-top: 1px solid #e2e8f0;
        }

        .btn-crud {
            height: 42px;
            padding: 0 20px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            flex: 1;
            min-width: 130px;
            text-align: center;
            transition: all 0.2s ease;
            border: none;
            letter-spacing: 0.3px;
        }

        .btn-insertar {
            background-color: #16a34a;
            color: #ffffff;
        }
        .btn-insertar:hover {
            background-color: #15803d;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.25);
        }

        .btn-actualizar {
            background-color: #f26522;
            color: #ffffff;
        }
        .btn-actualizar:hover {
            background-color: #e05411;
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.28);
        }

        .btn-eliminar {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }
        .btn-eliminar:hover {
            background-color: #dc2626;
            color: #ffffff;
            border-color: #dc2626;
        }

        .btn-limpiar {
            background-color: #ffffff;
            color: #475569;
            border: 1px solid #cbd5e1;
        }
        .btn-limpiar:hover {
            background-color: #f1f5f9;
            color: #0f172a;
        }

        .table-toolbar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .search-box {
            display: flex;
            align-items: center;
            gap: 10px;
            flex: 1;
            min-width: 280px;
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
            height: 44px;
            padding: 10px 16px 10px 42px;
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
            white-space: nowrap;
        }

        .btn-search:hover {
            background-color: #f26522;
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.25);
        }

        .btn-reporte {
            height: 44px;
            background-color: #fff3eb;
            color: #f26522;
            border: 1px solid rgba(242, 101, 34, 0.35);
            padding: 0 20px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .btn-reporte:hover {
            background-color: #f26522;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.25);
        }

        .table-responsive-wrap {
            width: 100%;
            overflow-x: auto;
            border-radius: 16px;
            border: 1px solid #e2e8f0;
        }

        .custom-grid {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            margin: 0;
        }

        .custom-grid th {
            background-color: #f8fafc;
            color: #475569;
            padding: 14px 14px;
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            text-align: left;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }

        .custom-grid td {
            padding: 13px 14px;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            text-align: left;
            font-size: 14px;
            color: #334155;
        }

        .custom-grid tr:hover td {
            background-color: #fffaf7;
        }

        .custom-grid tr:last-child td {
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

        .pet-name-cell {
            font-weight: 700;
            color: #0f172a;
        }

        .img-thumb {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            object-fit: cover;
            display: block;
            border: 2px solid #fff3eb;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
        }

        .badge-pet {
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
            letter-spacing: 0.3px;
            white-space: nowrap;
        }
        .badge-disponible { background-color: #dcfce7; color: #166534; border: 1px solid #bbf7d0; }
        .badge-urgente    { background-color: #fef2f2; color: #dc2626; border: 1px solid #fecaca; }
        .badge-proceso    { background-color: #fef3c7; color: #92400e; border: 1px solid #fde68a; }
        .badge-adoptado   { background-color: #e0f2fe; color: #075985; border: 1px solid #bae6fd; }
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
                                <circle cx="12" cy="12" r="10"></circle>
                                <line x1="12" y1="8" x2="12" y2="16"></line>
                                <line x1="8" y1="12" x2="16" y2="12"></line>
                            </svg>
                        </div>
                        <div>
                            <span class="module-tag">Módulo Administrativo</span>
                            <h1 class="header-title">Registrar Nueva Mascota</h1>
                            <p class="header-sub">Publica nuevos rescatados en el catálogo, actualiza su estado o genera el reporte PDF.</p>
                        </div>
                    </div>

                    <asp:Button ID="btnAnterior" runat="server" CssClass="btn-back-top" Text="← Volver al panel" OnClick="btnAnterior_Click" CausesValidation="False" />
                </div>

                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True" ShowSummary="False" />

                <!-- Formulario de Registro / Edición -->
                <div class="form-section-box">
                    <div class="form-row">
                        <div class="form-group" style="max-width: 220px;">
                            <label>ID (Actualizar / Eliminar)</label>
                            <asp:TextBox ID="txtID" runat="server" CssClass="form-control" Placeholder="Ej: 1"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Nombre del perro <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtNombre" ErrorMessage="no dejar en blanco" Display="Dynamic" CssClass="val-star">*</asp:RequiredFieldValidator></label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" Placeholder="Ej: Bobby"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Raza <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtRaza" ErrorMessage="no dejar en blanco" Display="Dynamic" CssClass="val-star">*</asp:RequiredFieldValidator></label>
                            <asp:TextBox ID="txtRaza" runat="server" CssClass="form-control" Placeholder="Ej: Beagle"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>
                                Edad (Años)
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtEdad" ErrorMessage="no dejar en blanco" Display="Dynamic" CssClass="val-star">*</asp:RequiredFieldValidator>
                                <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtEdad" ErrorMessage="La edad debe estar de un rango de 0-20" MaximumValue="20" MinimumValue="0" Type="Integer" Display="Dynamic" CssClass="val-star">*</asp:RangeValidator>
                            </label>
                            <asp:TextBox ID="txtEdad" runat="server" CssClass="form-control" Placeholder="Ej: 2"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Tamaño</label>
                            <asp:DropDownList ID="ddlTamaño" runat="server" CssClass="form-control">
                                <asp:ListItem>Pequeño</asp:ListItem>
                                <asp:ListItem>Mediano</asp:ListItem>
                                <asp:ListItem>Grande</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label>Nivel de Energía</label>
                            <asp:DropDownList ID="ddlNivel" runat="server" CssClass="form-control">
                                <asp:ListItem Value="Baja">Bajo (Tranquilo/Senior)</asp:ListItem>
                                <asp:ListItem Value="Media">Medio (Activo normal)</asp:ListItem>
                                <asp:ListItem Value="Alta">Alto (Requiere mucho ejercicio)</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label>Estado</label>
                            <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-control">
                                <asp:ListItem Value="Disponible">Disponible</asp:ListItem>
                                <asp:ListItem Value="Urgente">Urgente</asp:ListItem>
                                <asp:ListItem Value="En Proceso">En Proceso</asp:ListItem>
                                <asp:ListItem Value="Adoptado">Adoptado</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>URL de la Foto</label>
                            <asp:TextBox ID="txtURL" runat="server" CssClass="form-control" Placeholder="https://... o img/perros/archivo.jpg"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Descripción / Historia <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtDescripcion" ErrorMessage="no dejar en blanco" Display="Dynamic" CssClass="val-star">*</asp:RequiredFieldValidator></label>
                        <asp:TextBox ID="txtDescripcion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" Placeholder="Cuenta un poco sobre su personalidad..."></asp:TextBox>
                    </div>

                    <div class="crud-actions">
                        <asp:Button ID="btnInsertar" runat="server" CssClass="btn-crud btn-insertar" Text="INSERTAR" OnClick="btnInsertar_Click" />
                        <asp:Button ID="btnActualizar" runat="server" CssClass="btn-crud btn-actualizar" Text="ACTUALIZAR" OnClick="btnActualizar_Click" CausesValidation="False" />
                        <asp:Button ID="btnEliminar" runat="server" CssClass="btn-crud btn-eliminar" Text="ELIMINAR" OnClick="btnEliminar_Click" CausesValidation="False" />
                        <asp:Button ID="btnLimpiar" runat="server" CssClass="btn-crud btn-limpiar" Text="LIMPIAR" OnClick="btnLimpiar_Click" CausesValidation="False" />
                    </div>
                </div>

                <!-- Barra de Búsqueda  Botón Reporte PDF -->
                <div class="table-toolbar">
                    <div class="search-box">
                        <div class="search-input-wrap">
                            <svg class="search-icon-svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="11" cy="11" r="8"></circle>
                                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                            </svg>
                            <asp:TextBox ID="txtBusqueda" runat="server" CssClass="input-search" Placeholder="Buscar mascota por ID o nombre..."></asp:TextBox>
                        </div>
                        <asp:Button ID="btnBuscar" runat="server" CssClass="btn-search" Text="Buscar" OnClick="btnBuscar_Click" CausesValidation="False" />
                    </div>

                    <asp:Button ID="btnGenerarPDF" runat="server" Text="Generar Reporte PDF" CssClass="btn-reporte" OnClick="btnGenerarPDF_Click" CausesValidation="false" />
                </div>

                <!-- Tabla de Mascotas Registradas -->
                <div class="table-responsive-wrap">
                    <asp:GridView ID="grvMascotas" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None"
                        EmptyDataText="No se encontraron mascotas registradas.">
                        <Columns>
                            <asp:TemplateField HeaderText="ID">
                                <ItemTemplate>
                                    <span class="id-pill">#<%# Eval("ID") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Foto">
                                <ItemTemplate>
                                    <asp:Image ID="imgMascota" runat="server" CssClass="img-thumb" 
                                        ImageUrl='<%# string.IsNullOrEmpty(Eval("Foto") as string) ? "~/icon1.PNG" : Eval("Foto") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Nombre">
                                <ItemTemplate>
                                    <span class="pet-name-cell"><%# Eval("Nombre") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Raza" HeaderText="Raza" />
                            <asp:BoundField DataField="Edad" HeaderText="Edad" />
                            <asp:BoundField DataField="Tamano" HeaderText="Tamaño" />
                            <asp:BoundField DataField="Energia" HeaderText="Energía" />

                            <asp:TemplateField HeaderText="Estado">
                                <ItemTemplate>
                                    <span class='<%# 
                                        Eval("Estado").ToString() == "Urgente" ? "badge-pet badge-urgente" :
                                        Eval("Estado").ToString() == "En Proceso" ? "badge-pet badge-proceso" :
                                        Eval("Estado").ToString() == "Adoptado" ? "badge-pet badge-adoptado" :
                                        "badge-pet badge-disponible" %>'>
                                        <%# Eval("Estado") %>
                                    </span>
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