<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrarUsuario.aspx.cs" Inherits="DogRescate.RegistrarUsuario" %>
<%@ Register Src="~/modelo/Header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/modelo/Footer.ascx" TagPrefix="uc" TagName="Footer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Registro de Usuario - Dog Rescate</title>

    <link rel="stylesheet" href="<%= ResolveUrl("~/estilos/styles.css") %>?v=11" />
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }

        .auto-style4 {
            height: 9px;
            text-align: center;
            font-size: large;
        }

        .auto-style7 {
            width: 465px;
            height: 49px;
        }

        .auto-style9 {
            width: 465px;
            height: 40px;
        }

        .auto-style11 {
            width: 465px;
            height: 42px;
        }

        .auto-style12 {
            height: 42px;
        }

        .auto-style13 {
            height: 41px;
        }

        .auto-style14 {
            width: 465px;
            height: 48px;
        }

        .auto-style16 {
            width: 443px;
            height: 49px;
        }

        .auto-style17 {
            width: 443px;
            height: 40px;
        }

        .auto-style18 {
            width: 443px;
            height: 42px;
        }

        .auto-style19 {
            width: 443px;
            height: 48px;
        }

        .auto-style21 {
            width: 465px;
            height: 46px;
        }

        .auto-style22 {
            width: 443px;
            height: 46px;
        }

        .auto-style23 {
            height: 63px;
        }

    </style>
</head>

<body>
    <form id="form1" runat="server">

        <uc:Header ID="Header1" runat="server" />
<main class="registro-page">
    <section class="registro-card">
        <table class="auto-style1">
            <tr>
                <td class="auto-style4" colspan="2">
                    <strong>REGISTRARME</strong>
                </td>
            </tr>

            <tr>
                <td class="auto-style7">NOMBRE COMPLETO</td>
                <td class="auto-style16">
                    <asp:TextBox ID="txtNombre" runat="server" Height="28px" Width="473px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtNombre" Display="Dynamic" ErrorMessage="Error, campo vacío" ForeColor="#CC0000">*</asp:RequiredFieldValidator>
                </td>
            </tr>

            <tr>
                <td class="auto-style21">DNI / IDENTIFICACIÓN</td>
                <td class="auto-style22">
                    <asp:TextBox ID="txtDni" runat="server" Height="30px" Width="472px" MaxLength="8"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtDni" ErrorMessage="DNI debe tener 8 dígitos" ForeColor="#CC0000" ValidationExpression="^[0-9]{8}$">*</asp:RegularExpressionValidator>
                </td>
            </tr>

            <tr>
                <td class="auto-style9">CREA UN USUARIO</td>
                <td class="auto-style17">
                    <asp:TextBox ID="txtUsuario" runat="server" Height="25px" Width="472px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtUsuario" Display="Dynamic" ErrorMessage="El usuario es obligatorio" ForeColor="#CC0000">*</asp:RequiredFieldValidator>
                </td>
            </tr>

            <tr>
                <td class="auto-style11">CONTRASEÑA</td>
                <td class="auto-style18">
                    <asp:TextBox ID="txtContraseña" runat="server" Height="33px" TextMode="Password" Width="469px"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td class="auto-style11">VERIFICAR CONTRASEÑA</td>
                <td class="auto-style18">
                    <asp:TextBox ID="txtVerificar" runat="server" Height="25px" TextMode="Password" Width="471px"></asp:TextBox>
                    <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtContraseña" ControlToValidate="txtVerificar" Display="Dynamic" ErrorMessage="Las contraseñas no coinciden" ForeColor="#CC0000">*</asp:CompareValidator>
                </td>
            </tr>

            <tr>
                <td class="auto-style23" colspan="2">
                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" Height="51px" />
                </td>
            </tr>

            <tr>
                <td class="auto-style13" colspan="2">Foto para reconocimiento facial</td>
            </tr>

            <tr>

   <td class="auto-style14" colspan="2" style="padding-top: 8px; padding-bottom: 16px; text-align: center;">
    <div style="display: flex; justify-content: center; align-items: center; gap: 14px; flex-wrap: wrap;">
        
        <asp:FileUpload ID="fuFoto" runat="server" accept="image/*" style="display: none;" onchange="mostrarNombreArchivo(this);" />
        
        <label for="<%= fuFoto.ClientID %>" 
               style="background-color: #f26522; color: #ffffff; border: none; padding: 0 20px; height: 40px; border-radius: 8px; font-size: 13px; font-weight: 600; cursor: pointer; margin: 0; display: inline-flex; align-items: center; justify-content: center; box-sizing: border-box;">
            📁 Elegir archivo
        </label>

        <asp:Button ID="btnIrCaptura" runat="server" Text="📷 Capturar foto con Cámara" 
                    CausesValidation="false" OnClick="btnIrCaptura_Click" 
                    style="background-color: #f26522; color: #ffffff; border: none; padding: 0 20px; height: 40px; border-radius: 8px; font-size: 13px; font-weight: 600; cursor: pointer; margin: 0; box-sizing: border-box;" />
    </div>

    <div style="margin-top: 10px; text-align: center;">
        <asp:Label ID="lblEstadoBiometria" runat="server" Font-Bold="true" ForeColor="Green" style="font-size: 14px;"></asp:Label>
    </div>

    <script type="text/javascript">
        function mostrarNombreArchivo(input) {
            var lbl = document.getElementById('<%= lblEstadoBiometria.ClientID %>');
            if (!lbl) return;

            if (input.files && input.files.length > 0) {
                lbl.innerText = "Foto cargada y lista para guardar";
                lbl.style.color = "green";
                lbl.style.display = "inline-block";
            } else {
                lbl.innerText = "";
                lbl.style.display = "none";
            }
        }
    </script>
</td>
            </tr>

            <tr>
                <td class="auto-style12" colspan="2">
                    <asp:Button ID="Button2" runat="server" Text="REGISTRARME" Width="1043px" OnClick="Button2_Click" />
                </td>
            </tr>
        </table>
    </section>
</main>

        <uc:Footer ID="Footer1" runat="server" />

    </form>
</body>
</html>