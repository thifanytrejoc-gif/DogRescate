using System;
using System.Web.UI.WebControls;

namespace DogRescate
{
    public partial class gestionarHistorialMedico : System.Web.UI.Page
    {
        private adopcionMedicoDAO dao = new adopcionMedicoDAO();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarMascotas();
                CargarTabla();
            }
        }

        private void CargarMascotas()
        {
            ddlMascotas.DataSource = dao.ListarMascotas();
            ddlMascotas.DataTextField = "Nombre";
            ddlMascotas.DataValueField = "ID";
            ddlMascotas.DataBind();
        }

        private void CargarTabla(string filtro = "")
        {
            gvHistorial.DataSource = dao.ListarHistorial(filtro);
            gvHistorial.DataBind();
        }

        protected void btnInsertar_Click(object sender, EventArgs e)
        {
            if (ddlMascotas.Items.Count == 0) return;

            HistorialMedico h = new HistorialMedico
            {
                MascotaId = int.Parse(ddlMascotas.SelectedValue),
                TipoAtencion = ddlTipoAtencion.SelectedValue,
                Descripcion = txtDescripcion.Text.Trim(),
                Veterinario = txtVeterinario.Text.Trim(),
                EstadoSalud = ddlEstadoSalud.SelectedValue,
                Observaciones = txtObservaciones.Text.Trim(),
                ProximaCita = string.IsNullOrEmpty(txtProximaCita.Text) ? (DateTime?)null : DateTime.Parse(txtProximaCita.Text)
            };

            if (dao.InsertarHistorial(h, out string rutaPdf))
            {
                Limpiar();
                CargarTabla();
                ClientScript.RegisterStartupScript(GetType(), "ok", $"alert('Registro médico guardado y PDF generado.'); window.open('{ResolveUrl(rutaPdf)}', '_blank');", true);
            }
        }

        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfIdHistorial.Value)) return;

            HistorialMedico h = new HistorialMedico
            {
                Id = int.Parse(hfIdHistorial.Value),
                MascotaId = int.Parse(ddlMascotas.SelectedValue),
                TipoAtencion = ddlTipoAtencion.SelectedValue,
                Descripcion = txtDescripcion.Text.Trim(),
                Veterinario = txtVeterinario.Text.Trim(),
                EstadoSalud = ddlEstadoSalud.SelectedValue,
                Observaciones = txtObservaciones.Text.Trim(),
                ProximaCita = string.IsNullOrEmpty(txtProximaCita.Text) ? (DateTime?)null : DateTime.Parse(txtProximaCita.Text)
            };

            if (dao.ActualizarHistorial(h, out string rutaPdf))
            {
                Limpiar();
                CargarTabla();
                ClientScript.RegisterStartupScript(GetType(), "upd", $"alert('Registro actualizado y PDF regenerado.'); window.open('{ResolveUrl(rutaPdf)}', '_blank');", true);
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfIdHistorial.Value)) return;
            if (dao.EliminarHistorial(int.Parse(hfIdHistorial.Value)))
            {
                Limpiar();
                CargarTabla();
                ClientScript.RegisterStartupScript(GetType(), "del", "alert('Registro eliminado.');", true);
            }
        }

        protected void gvHistorial_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            var reg = dao.ObtenerHistorialPorId(id);
            if (reg == null) return;

            if (e.CommandName == "Seleccionar")
            {
                hfIdHistorial.Value = reg.Id.ToString();
                if (ddlMascotas.Items.FindByValue(reg.MascotaId.ToString()) != null)
                    ddlMascotas.SelectedValue = reg.MascotaId.ToString();
                ddlTipoAtencion.SelectedValue = reg.TipoAtencion;
                ddlEstadoSalud.SelectedValue = reg.EstadoSalud;
                txtDescripcion.Text = reg.Descripcion;
                txtVeterinario.Text = reg.Veterinario;
                txtObservaciones.Text = reg.Observaciones;
                txtProximaCita.Text = reg.ProximaCita.HasValue ? reg.ProximaCita.Value.ToString("yyyy-MM-dd") : "";
            }
            else if (e.CommandName == "ExportarPdf")
            {
                var mascota = dao.ObtenerMascotaPorId(reg.MascotaId);
                var lista = dao.ListarHistorialPorMascota(reg.MascotaId);
                string rutaPdf = PdfCorreoHelper.GenerarPdfHistorialMedico(reg, mascota, lista);
                ClientScript.RegisterStartupScript(GetType(), "pdf", $"window.open('{ResolveUrl(rutaPdf)}', '_blank');", true);
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e) => CargarTabla(txtBuscar.Text.Trim());
        protected void btnLimpiar_Click(object sender, EventArgs e) => Limpiar();
        protected void btnVolver_Click(object sender, EventArgs e) => Response.Redirect("formAdmin.aspx");

        private void Limpiar()
        {
            hfIdHistorial.Value = "";
            txtDescripcion.Text = "";
            txtVeterinario.Text = "";
            txtProximaCita.Text = "";
            txtObservaciones.Text = "";
        }
    }
}