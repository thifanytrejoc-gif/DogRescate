

using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DogRescate
{
    public partial class gestionarRescates : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarRescates();
            }
        }

        private void CargarRescates()
        {
            using (DataClasses1DataContext db =
                new DataClasses1DataContext())
            {
                var lista = db.SolicitudesRescate
                    .OrderBy(r => r.Id)
                    .ToList()
                    .Select(r => new
                    {
                        r.Id,
                        r.NombreReportante,
                        r.Telefono,
                        r.Distrito,
                        r.Raza,
                        r.Estado,
                        FechaTexto = r.FechaSolicitud
                            .ToString("dd/MM/yyyy HH:mm")
                    })
                    .ToList();

                gvRescates.DataSource = lista;
                gvRescates.DataBind();
            }
        }

        protected string ObtenerClaseEstado(object estado)
        {
            string valor = Convert.ToString(estado);

            switch (valor)
            {
                case "Pendiente":
                    return "estado-pendiente";

                case "Aprobado":
                    return "estado-aprobado";

                case "Rechazado":
                    return "estado-rechazado";

                default:
                    return "estado-otro";
            }
        }

        protected void gvRescates_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            if (e.CommandName != "Revisar")
                return;

            int id;

            if (!int.TryParse(
                Convert.ToString(e.CommandArgument), out id))
                return;

            MostrarDetalle(id);
        }

        private void MostrarDetalle(int id)
        {
            using (DataClasses1DataContext db =
                new DataClasses1DataContext())
            {
                var rescate = db.SolicitudesRescate
                    .FirstOrDefault(r => r.Id == id);

                if (rescate == null)
                {
                    MostrarMensaje("No se encontró el reporte.");
                    pnlDetalle.Visible = false;
                    return;
                }

                ViewState["IdRescate"] = rescate.Id;

                lblId.Text = rescate.Id.ToString();

                lblNombre.Text =
                    Server.HtmlEncode(rescate.NombreReportante ?? "");

                lblTelefono.Text =
                    Server.HtmlEncode(rescate.Telefono ?? "");

                lblUbicacion.Text =
                    Server.HtmlEncode(rescate.Ubicacion ?? "");

                lblDistrito.Text =
                    Server.HtmlEncode(rescate.Distrito ?? "");

                lblRaza.Text =
                    Server.HtmlEncode(rescate.Raza ?? "No especificada");

                lblEdad.Text =
                    Server.HtmlEncode(
                        rescate.EdadAproximada ?? "No especificada");

                lblTamano.Text =
                    Server.HtmlEncode(rescate.Tamano ?? "");

                lblGenero.Text =
                    Server.HtmlEncode(rescate.Genero ?? "");

                lblCondicion.Text =
                    Server.HtmlEncode(rescate.CondicionAnimal ?? "");

                lblFecha.Text =
                    rescate.FechaSolicitud.ToString(
                        "dd/MM/yyyy HH:mm");

                lblEstado.Text =
                    Server.HtmlEncode(rescate.Estado ?? "");

                lblDescripcion.Text =
                    Server.HtmlEncode(rescate.Descripcion ?? "");

                bool tieneFoto =
                    !string.IsNullOrWhiteSpace(rescate.Foto);

                imgMascota.Visible = tieneFoto;
                lblSinFoto.Visible = !tieneFoto;

                if (tieneFoto)
                {
                    string ruta = rescate.Foto.Trim();

                    if (ruta.StartsWith(
                        "FotosRescates/",
                        StringComparison.OrdinalIgnoreCase)
                        && !ruta.Contains("..")
                        && !ruta.Contains("\\"))
                    {
                        imgMascota.ImageUrl = "~/" + ruta;
                    }
                    else
                    {
                        imgMascota.Visible = false;
                        lblSinFoto.Visible = true;
                    }
                }

                bool pendiente =
                    rescate.Estado == "Pendiente";

                btnAprobar.Visible = pendiente;
                btnRechazar.Visible = pendiente;
                btnRegistrarAdopcion.Visible = rescate.Estado == "Aprobado";

                pnlDetalle.Visible = true;
            }
        }

        protected void btnAprobar_Click(
            object sender, EventArgs e)
        {
            CambiarEstado("Aprobado");
        }

        protected void btnRechazar_Click(
            object sender, EventArgs e)
        {
            CambiarEstado("Rechazado");
        }

        private void CambiarEstado(string nuevoEstado)
        {
            if (ViewState["IdRescate"] == null)
            {
                MostrarMensaje(
                    "Primero selecciona un reporte.");
                return;
            }

            int id = Convert.ToInt32(
                ViewState["IdRescate"]);

            try
            {
                using (DataClasses1DataContext db =
                    new DataClasses1DataContext())
                {
                    var rescate = db.SolicitudesRescate
                        .FirstOrDefault(r => r.Id == id);

                    if (rescate == null)
                    {
                        MostrarMensaje(
                            "El reporte ya no existe.");
                        pnlDetalle.Visible = false;
                        return;
                    }

                    if (rescate.Estado != "Pendiente")
                    {
                        MostrarMensaje(
                            "Este reporte ya fue revisado.");
                        MostrarDetalle(id);
                        CargarRescates();
                        return;
                    }

                    rescate.Estado = nuevoEstado;

                    db.SubmitChanges();
                }

                CargarRescates();
                MostrarDetalle(id);

                MostrarMensaje(
                    "Reporte " +
                    nuevoEstado.ToLower() +
                    " correctamente.");
            }
            catch (Exception)
            {
                MostrarMensaje(
                    "No se pudo actualizar el reporte.");
            }
        }

        protected void btnRegistrarAdopcion_Click(object sender, EventArgs e)
        {
            if (ViewState["IdRescate"] == null)
            {
                MostrarMensaje("Primero selecciona un reporte.");
                return;
            }

            int id = Convert.ToInt32(ViewState["IdRescate"]);

            using (DataClasses1DataContext db = new DataClasses1DataContext())
            {
                var rescate = db.SolicitudesRescate
                    .FirstOrDefault(r => r.Id == id);

                if (rescate == null || rescate.Estado != "Aprobado")
                {
                    MostrarMensaje("El reporte debe estar aprobado.");
                    return;
                }
            }

            Response.Redirect("~/registrarMascota.aspx?reporteId=" + id);
        }

        protected void btnCerrar_Click(
            object sender, EventArgs e)
        {
            pnlDetalle.Visible = false;
            ViewState["IdRescate"] = null;
        }

        protected void btnVolver_Click(
            object sender, EventArgs e)
        {
            Response.Redirect("formAdmin.aspx");
        }

        private void MostrarMensaje(string mensaje)
        {
            string texto = mensaje
                .Replace("\\", "\\\\")
                .Replace("'", "\\'")
                .Replace("\r", " ")
                .Replace("\n", " ");

            ClientScript.RegisterStartupScript(
                GetType(),
                "mensaje",
                "alert('" + texto + "');",
                true);
        }
    }
}
