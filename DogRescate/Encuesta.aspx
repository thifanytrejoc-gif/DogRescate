<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Encuesta.aspx.cs" Inherits="DogRescate.Encuesta" %>
<%@ Register TagPrefix="uc" TagName="Header" Src="~/modelo/Header.ascx" %>
<%@ Register TagPrefix="uc" TagName="Footer" Src="~/modelo/Footer.ascx" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Encuesta de Adopción | Dog Rescate</title>

    <link rel="stylesheet" href="estilos/styles.css" />

    <style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 0;
    background: #F5F1E8;
    color: #302820;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 15px;
    letter-spacing: normal;
    font-stretch: normal;
}


.encuesta-container {
    max-width: 850px;
    margin: 130px auto 80px;
    padding: 0 20px;
}

.encuesta-intro {
    text-align: center;
    margin-bottom: 35px;
}

.encuesta-label {
    display: inline-block;
    color: #C65325;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 1.5px;
    text-transform: uppercase;
}

.encuesta-intro h1 {
    margin: 15px 0;
    font-family: Georgia, serif;
    font-size: clamp(30px, 4vw, 42px);
    font-weight: 700;
    line-height: 1.25;
    letter-spacing: -.7px;
}

.encuesta-intro p {
    max-width: 650px;
    margin: auto;
    color: #71685E;
    font-size: 15px;
    line-height: 1.7;
    letter-spacing: 0;
}


.encuesta-card {
    padding: 38px;
    background: #FFFEFC;
    border: 1px solid #E8DED0;
    border-radius: 20px;
    box-shadow: 0 12px 35px rgba(54, 39, 24, .07);
}

.encuesta-progreso {
    margin-bottom: 30px;
    color: #C65325;
    font-size: 13px;
    font-weight: 700;
    letter-spacing: .3px;
}

.encuesta-progreso-linea {
    width: 100%;
    height: 6px;
    margin-top: 10px;
    background: #F0E5D9;
    border-radius: 20px;
}

.encuesta-progreso-linea div {
    width: 100%;
    height: 100%;
    background: #EC5018;
    border-radius: 20px;
}


.pregunta {
    padding: 23px 0;
    border-bottom: 1px solid #EEE5DA;
}

.pregunta-titulo {
    display: block;
    margin-bottom: 17px;
    color: #302820;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 17px;
    font-weight: 650;
    line-height: 1.55;
    letter-spacing: 0;
}

.pregunta-numero {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 29px;
    height: 29px;
    margin-right: 9px;
    background: #F9E8DB;
    color: #C65325;
    border-radius: 50%;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 13px;
    font-weight: 700;
}


.opciones {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
}

.opciones label {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 11px 17px;
    background: #F8F4ED;
    border: 1px solid #E8DED0;
    border-radius: 25px;
    color: #50483F;
    cursor: pointer;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 14px;
    font-weight: 500;
    letter-spacing: 0;
    transition: .2s;
}

.opciones label:hover {
    background: #FCE9DC;
    border-color: #EC5018;
}

.opciones input {
    accent-color: #EC5018;
    cursor: pointer;
}


.correo-section {
    margin-top: 35px;
    padding: 25px;
    background: #F8F4ED;
    border-radius: 15px;
}

.correo-section h3 {
    margin: 0 0 10px;
    font-family: Georgia, serif;
    font-size: 22px;
    line-height: 1.35;
}

.correo-section p {
    margin-bottom: 18px;
    color: #71685E;
    font-size: 14px;
    line-height: 1.65;
}

.correo-input {
    width: 100%;
    padding: 15px;
    background: white;
    border: 1px solid #DED3C5;
    border-radius: 9px;
    outline: none;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 15px;
}

.correo-input:focus {
    border-color: #EC5018;
    box-shadow: 0 0 0 3px rgba(236, 80, 24, .10);
}


.encuesta-actions {
    margin-top: 30px;
    text-align: center;
}

.btn-enviar {
    padding: 15px 35px;
    background: #EC5018;
    color: white;
    border: none;
    border-radius: 35px;
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    transition: .2s;
}

.btn-enviar:hover {
    background: #C94313;
    transform: translateY(-2px);
}

.volver {
    display: inline-block;
    margin-top: 20px;
    color: #766B60;
    text-decoration: none;
    font-size: 14px;
}

.volver:hover {
    color: #EC5018;
}


.mensaje {
    display: block;
    margin-top: 20px;
    padding: 15px;
    border-radius: 10px;
    font-size: 14px;
    line-height: 1.7;
    text-align: center;
}

.mensaje-error {
    background: #FCE8E5;
    color: #A52A1D;
}

.mensaje-resultado {
    background: #EAF4E7;
    color: #315B35;
    border: 1px solid #C9DEC3;
}

.mensaje-resultado h2 {
    font-family: Georgia, serif;
    line-height: 1.35;
}

.mensaje-resultado strong {
    font-size: 17px;
}


@media(max-width: 600px) {
    .encuesta-container {
        margin: 110px auto 50px;
    }

    .encuesta-card {
        padding: 22px 17px;
    }

    .encuesta-intro h1 {
        font-size: 30px;
    }

    .pregunta-titulo {
        font-size: 16px;
    }

    .opciones {
        flex-direction: column;
    }

    .opciones label {
        width: 100%;
    }

    .correo-section {
        padding: 20px;
    }

    .btn-enviar {
        width: 100%;
    }
}

    </style>

</head>

<body>

<form id="form1" runat="server">
    <uc:Header ID="Header1" runat="server" />

    <main class="encuesta-container">

        <div class="encuesta-intro">

            <span class="encuesta-label">
                Adopción responsable
            </span>

            <h1>¿Estás preparado para adoptar?</h1>

            <p>
                Adoptar es una decisión importante que requiere amor,
                tiempo y responsabilidad. Responde estas preguntas
                y descubre si estás preparado para recibir a un nuevo
                integrante en tu familia.
            </p>

        </div>

        <div class="encuesta-card">

            <div class="encuesta-progreso">

                ENCUESTA DE ADOPCIÓN · 8 PREGUNTAS

                <div class="encuesta-progreso-linea">
                    <div></div>
                </div>

            </div>

            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">1</span>
                    ¿Tienes suficiente tiempo para cuidar y atender a un perro diariamente?
                </asp:Label>

                <asp:RadioButtonList ID="rblP1" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

         
            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">2</span>
                    ¿Cuentas con los recursos económicos para su alimentación y atención veterinaria?
                </asp:Label>

                <asp:RadioButtonList ID="rblP2" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

         
            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">3</span>
                    ¿Todos los integrantes de tu hogar están de acuerdo con la adopción?
                </asp:Label>

                <asp:RadioButtonList ID="rblP3" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">4</span>
                    ¿Tienes un espacio adecuado y seguro para que el perro pueda vivir?
                </asp:Label>

                <asp:RadioButtonList ID="rblP4" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">5</span>
                    ¿Estás dispuesto a llevarlo al veterinario cuando sea necesario?
                </asp:Label>

                <asp:RadioButtonList ID="rblP5" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">6</span>
                    ¿Comprendes que adoptar implica una responsabilidad durante toda la vida del perro?
                </asp:Label>

                <asp:RadioButtonList ID="rblP6" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

     
            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">7</span>
                    ¿Tienes paciencia para educarlo y adaptarlo a su nuevo hogar?
                </asp:Label>

                <asp:RadioButtonList ID="rblP7" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

        
            <div class="pregunta">

                <asp:Label runat="server" CssClass="pregunta-titulo">
                    <span class="pregunta-numero">8</span>
                    ¿Estás dispuesto a brindarle cariño, protección y atención incluso en momentos difíciles?
                </asp:Label>

                <asp:RadioButtonList ID="rblP8" runat="server"
                    CssClass="opciones" RepeatDirection="Horizontal">
                    <asp:ListItem Value="2">Sí</asp:ListItem>
                    <asp:ListItem Value="1">A veces</asp:ListItem>
                    <asp:ListItem Value="0">No</asp:ListItem>
                </asp:RadioButtonList>

            </div>

          
            <div class="correo-section">

                <h3>Tu correo electrónico</h3>

                <p>
                    Ingresa tu correo. 
                </p>

                <asp:TextBox ID="txtCorreo" runat="server"
                    CssClass="correo-input"
                    TextMode="Email"
                    placeholder="ejemplo@gmail.com"
                    MaxLength="150">
                </asp:TextBox>

            </div>

    
            <div class="encuesta-actions">

                <asp:Button ID="btnEnviar" runat="server"
                    Text="Finalizar encuesta →"
                    CssClass="btn-enviar"
                    OnClick="btnEnviar_Click" />

                <br />

                <a href="Inicio.aspx" class="volver">
                    ← Volver a Dog Rescate
                </a>

                <asp:Label ID="lblMensaje" runat="server"></asp:Label>

            </div>

            <asp:Panel ID="pnlResultado" runat="server"
                Visible="false"
                CssClass="mensaje mensaje-resultado">

                <h2>¡Gracias por participar!</h2>

                <asp:Label ID="lblResultado" runat="server"></asp:Label>

            </asp:Panel>

        </div>

    </main>

    <uc:Footer ID="Footer1" runat="server" />

</form>

</body>
</html>