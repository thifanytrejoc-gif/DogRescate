<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gestionarHistorialMedico.aspx.cs" Inherits="DogRescate.gestionarHistorialMedico" %>
<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dog Rescate - Historial Médico</title>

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
            max-width: 1220px;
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
            margin-bottom: 28px;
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

        .form-group-2 {
            flex: 2;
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

        textarea.form-control {
            height: auto !important;
            min-height: 76px !important;
            resize: vertical;
        }

        .form-control:focus {
            border-color: #f26522 !important;
            box-shadow: 0 0 0 3px rgba(242, 101, 34, 0.12) !important;
        }

        .crud-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 22px;
            padding-top: 18px;
            border-top: 1px solid #e2e8f0;
        }

        .btn-acc {
            height: 42px;
            padding: 0 20px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            flex: 1;
            min-width: 140px;
            text-align: center;
            transition: all 0.2s ease;
            border: none;
            letter-spacing: 0.3px;
        }

        .btn-ins {
            background-color: #16a34a;
            color: #ffffff;
            flex: 1.4;
        }
        .btn-ins:hover {
            background-color: #15803d;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.25);
        }

        .btn-act {
            background-color: #f26522;
            color: #ffffff;
        }
        .btn-act:hover {
            background-color: #e05411;
            box-shadow: 0 4px 12px rgba(242, 101, 34, 0.28);
        }

        .btn-eli {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }
        .btn-eli:hover {
            background-color: #dc2626;
            color: #ffffff;
            border-color: #dc2626;
        }

        .btn-lim {
            background-color: #ffffff;
            color: #475569;
            border: 1px solid #cbd5e1;
        }
        .btn-lim:hover {
            background-color: #f1f5f9;
            color: #0f172a;
        }

        .search-box {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 22px;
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

        .btn-search {
            height: 44px;
            background-color: #1e293b;
            color: #ffffff;
            border: none;
            padding: 0 26px;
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
            padding: 14px 14px;
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            text-align: left;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }

        .custom-table td {
            padding: 13px 14px;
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

        .atencion-tag {
            font-weight: 600;
            color: #475569;
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 3px 10px;
            border-radius: 8px;
            font-size: 12px;
            display: inline-block;
        }

        .badge-salud {
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
            letter-spacing: 0.3px;
            white-space: nowrap;
        }
        .badge-sano        { background-color: #dcfce7; color: #166534; border: 1px solid #bbf7d0; }
        .badge-tratamiento { background-color: #fef3c7; color: #92400e; border: 1px solid #fde68a; }
        .badge-observacion { background-color: #e0f2fe; color: #075985; border: 1px solid #bae6fd; }

        .row-actions {
            display: flex;
            align-items: center;
            gap: 6px;
            white-space: nowrap;
        }

        .btn-row-sel {
            background-color: #fff3eb;
            color: #f26522;
            border: 1px solid rgba(242, 101, 34, 0.35);
            padding: 6px 12px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 11.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-row-sel:hover {
            background-color: #f26522;
            color: #ffffff;
        }

        .btn-row-pdf {
            background-color: #1e293b;
            color: #ffffff;
            border: none;
            padding: 7px 12px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 11.5px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-row-pdf:hover {
            background-color: #0284c7;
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
                                <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                            </svg>
                        </div>
                        <div>
                            <span class="module-tag">Módulo Clínico</span>
                            <h1 class="header-title">Gestión de Historial Médico</h1>
                            <p class="header-sub">Registra vacunas, desparasitaciones, controles clínicos y genera fichas médicas en PDF.</p>
                        </div>
                    </div>

                    <asp:Button ID="btnVolver" runat="server" Text="← Volver al panel" CssClass="btn-back-top" OnClick="btnVolver_Click" />
                </div>

                <!-- Formulario Clínico -->
                <div class="form-section-box">
                    <asp:HiddenField ID="hfIdHistorial" runat="server" />

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Mascota</label>
                            <asp:DropDownList ID="ddlMascotas" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Tipo de Atención</label>
                            <asp:DropDownList ID="ddlTipoAtencion" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Vacuna" Value="Vacuna"></asp:ListItem>
                                <asp:ListItem Text="Desparasitación" Value="Desparasitacion"></asp:ListItem>
                                <asp:ListItem Text="Tratamiento" Value="Tratamiento"></asp:ListItem>
                                <asp:ListItem Text="Control General" Value="Control"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Estado de Salud</label>
                            <asp:DropDownList ID="ddlEstadoSalud" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Sano" Value="Sano"></asp:ListItem>
                                <asp:ListItem Text="En tratamiento" Value="En tratamiento"></asp:ListItem>
                                <asp:ListItem Text="En observación" Value="Observacion"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group form-group-2">
                            <label class="form-label">Descripción / Vacuna aplicada</label>
                            <asp:TextBox ID="txtDescripcion" runat="server" CssClass="form-control" placeholder="Ej: Vacuna Séxtuple + Antirrábica"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Veterinario</label>
                            <asp:TextBox ID="txtVeterinario" runat="server" CssClass="form-control" placeholder="Dr. Pérez"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Próxima Cita (Opcional)</label>
                            <asp:TextBox ID="txtProximaCita" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Observaciones</label>
                        <asp:TextBox ID="txtObservaciones" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Indicaciones adicionales, dosis o evolución clínica..."></asp:TextBox>
                    </div>

                    <div class="crud-actions">
                        <asp:Button ID="btnInsertar" runat="server" Text="INSERTAR Y GENERAR PDF" CssClass="btn-acc btn-ins" OnClick="btnInsertar_Click" />
                        <asp:Button ID="btnActualizar" runat="server" Text="ACTUALIZAR" CssClass="btn-acc btn-act" OnClick="btnActualizar_Click" />
                        <asp:Button ID="btnEliminar" runat="server" Text="ELIMINAR" CssClass="btn-acc btn-eli" OnClick="btnEliminar_Click" OnClientClick="return confirm('¿Eliminar este registro médico?');" />
                        <asp:Button ID="btnLimpiar" runat="server" Text="LIMPIAR" CssClass="btn-acc btn-lim" OnClick="btnLimpiar_Click" />
                    </div>
                </div>

                <!-- Buscador -->
                <div class="search-box">
                    <div class="search-input-wrap">
                        <svg class="search-icon-svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <asp:TextBox ID="txtBuscar" runat="server" CssClass="input-search" placeholder="Buscar por nombre de mascota, tipo o estado..."></asp:TextBox>
                    </div>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn-search" OnClick="btnBuscar_Click" />
                </div>

                <!-- Tabla de Historial Médico -->
                <div class="table-responsive-wrap">
                    <asp:GridView ID="gvHistorial" runat="server" AutoGenerateColumns="False" CssClass="custom-table" GridLines="None"
                        OnRowCommand="gvHistorial_RowCommand" EmptyDataText="No hay registros médicos.">
                        <Columns>
                            <asp:TemplateField HeaderText="ID">
                                <ItemTemplate>
                                    <span class="id-pill">#<%# Eval("Id") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Mascota">
                                <ItemTemplate>
                                    <span class="pet-name-cell"><%# Eval("NombreMascota") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Raza" HeaderText="Raza" />

                            <asp:TemplateField HeaderText="Atención">
                                <ItemTemplate>
                                    <span class="atencion-tag"><%# Eval("TipoAtencion") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Descripcion" HeaderText="Descripción" />

                            <asp:TemplateField HeaderText="Estado">
                                <ItemTemplate>
                                    <span class='<%# 
                                        (Eval("EstadoSalud") != null && Eval("EstadoSalud").ToString().Contains("tratamiento")) ? "badge-salud badge-tratamiento" :
                                        (Eval("EstadoSalud") != null && Eval("EstadoSalud").ToString().Contains("Observ")) ? "badge-salud badge-observacion" :
                                        "badge-salud badge-sano" %>'>
                                        <%# Eval("EstadoSalud") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="FechaAtencion" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />

                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <div class="row-actions">
                                        <asp:Button ID="btnSel" runat="server" Text="Seleccionar" CommandName="Seleccionar" CommandArgument='<%# Eval("Id") %>' CssClass="btn-row-sel" />
                                        <asp:Button ID="btnPdf" runat="server" Text="PDF" CommandName="ExportarPdf" CommandArgument='<%# Eval("Id") %>' CssClass="btn-row-pdf" />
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