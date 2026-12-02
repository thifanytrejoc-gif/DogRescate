
using System;
using System.Net.Mail;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DogRescate
{
    public partial class Encuesta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            // VALIDAR LAS 8 PREGUNTAS

            if (rblP1.SelectedValue == "" ||
                rblP2.SelectedValue == "" ||
                rblP3.SelectedValue == "" ||
                rblP4.SelectedValue == "" ||
                rblP5.SelectedValue == "" ||
                rblP6.SelectedValue == "" ||
                rblP7.SelectedValue == "" ||
                rblP8.SelectedValue == "")
            {
                lblMensaje.Text = "Por favor, responde todas las preguntas.";
                lblMensaje.CssClass = "mensaje mensaje-error";
                pnlResultado.Visible = false;
                return;
            }

            // VALIDAR CORREO

            string correo = txtCorreo.Text.Trim();

            try
            {
                MailAddress validarCorreo = new MailAddress(correo);

                if (validarCorreo.Address != correo)
                {
                    throw new FormatException();
                }
            }
            catch
            {
                lblMensaje.Text = "Ingresa un correo electrónico válido.";
                lblMensaje.CssClass = "mensaje mensaje-error";
                pnlResultado.Visible = false;
                return;
            }

            // CALCULAR PUNTAJE

            int puntaje = 0;

            puntaje += int.Parse(rblP1.SelectedValue);
            puntaje += int.Parse(rblP2.SelectedValue);
            puntaje += int.Parse(rblP3.SelectedValue);
            puntaje += int.Parse(rblP4.SelectedValue);
            puntaje += int.Parse(rblP5.SelectedValue);
            puntaje += int.Parse(rblP6.SelectedValue);
            puntaje += int.Parse(rblP7.SelectedValue);
            puntaje += int.Parse(rblP8.SelectedValue);

            // DETERMINAR RESULTADO

            string resultado;
            string descripcion;

            if (puntaje >= 13)
            {
                resultado = "¡Estás preparado para adoptar!";

                descripcion = "Tus respuestas muestran una buena disposición " +
                    "para adoptar. Recuerda brindar amor, tiempo y cuidados.";
            }
            else if (puntaje >= 8)
            {
                resultado = "¡Estás en camino!";

                descripcion = "Tienes buenas intenciones, pero debes preparar " +
                    "algunos aspectos antes de adoptar.";
            }
            else
            {
                resultado = "Necesitas prepararte un poco más";

                descripcion = "Te recomendamos mejorar las condiciones " +
                    "necesarias antes de recibir a una mascota.";
            }

            // MOSTRAR RESULTADO

            lblMensaje.Text = "";

            lblResultado.Text =
                "<strong>" + resultado + "</strong><br /><br />" +
                descripcion +
                "<br /><br />Puntaje obtenido: " +
                puntaje + " de 16 puntos.";

            pnlResultado.Visible = true;

            // DESACTIVAR BOTON

            btnEnviar.Enabled = false;
        }
    }
}
