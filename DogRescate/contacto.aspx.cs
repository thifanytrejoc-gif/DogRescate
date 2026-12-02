
using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Web.UI;

namespace DogRescate
{
    public partial class contacto : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Page.Validate();

            if (!Page.IsValid ||
                string.IsNullOrWhiteSpace(txtNombre.Text) ||
                string.IsNullOrWhiteSpace(txtCorreo.Text) ||
                string.IsNullOrWhiteSpace(txtMensaje.Text))
            {
                MostrarMensaje("Completa todos los campos correctamente.");
                return;
            }

            try
            {
                string correoAlbergue = "dogrescate14@gmail.com";

                string claveAplicacion =
                    ConfigurationManager.AppSettings["GmailAppPassword"];

                if (string.IsNullOrWhiteSpace(claveAplicacion))
                {
                    MostrarMensaje("El correo del albergue no está configurado.");
                    return;
                }

                MailMessage mensaje = new MailMessage();

                mensaje.From = new MailAddress(correoAlbergue);
                mensaje.To.Add(correoAlbergue);

                mensaje.ReplyToList.Add(
                    new MailAddress(txtCorreo.Text.Trim()));

                mensaje.Subject = "Nuevo mensaje de contacto - DogRescate";

                mensaje.Body =
                    "Nombre: " + txtNombre.Text.Trim() +
                    "\nCorreo: " + txtCorreo.Text.Trim() +
                    "\n\nMensaje:\n" + txtMensaje.Text.Trim();

                using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.Credentials = new NetworkCredential(
                        correoAlbergue, claveAplicacion);

                    smtp.EnableSsl = true;
                    smtp.Timeout = 20000;

                    smtp.Send(mensaje);
                }

                mensaje.Dispose();

                MostrarMensaje("Mensaje enviado correctamente.");

                txtNombre.Text = "";
                txtCorreo.Text = "";
                txtMensaje.Text = "";
            }
            catch (Exception)
            {
                MostrarMensaje(
                    "No se pudo enviar el mensaje. Inténtalo nuevamente.");
            }
        }

        private void MostrarMensaje(string texto)
        {
            string mensaje = texto.Replace("'", "\\'");

            ClientScript.RegisterStartupScript(
                GetType(),
                "aviso",
                "alert('" + mensaje + "');",
                true);
        }
    }
}
