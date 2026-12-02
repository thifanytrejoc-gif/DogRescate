using System;

namespace DogRescate
{
    public partial class formAdmin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGestionarUsuarios_Click(object sender, EventArgs e)
        {
            Response.Redirect("gestionarUsuarios.aspx");
        }

        protected void btnGestionarSolicitudes_Click(object sender, EventArgs e)
        {
            Response.Redirect("gestionarSolicitudes.aspx");
        }

        protected void btnRegistrarMascota_Click(object sender, EventArgs e)
        {
            Response.Redirect("registrarMascota.aspx");
        }

        protected void btnHistorialMedico_Click(object sender, EventArgs e)
        {
            Response.Redirect("gestionarHistorialMedico.aspx");
        }

        protected void btnGestionarAdopciones_Click(object sender, EventArgs e)
        {
            Response.Redirect("gestionarAdopciones.aspx");
        }
    }
}