using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DogRescate
{
    public partial class gestionarAdopciones : System.Web.UI.Page
    {
        private adopcionMedicoDAO dao = new adopcionMedicoDAO();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarCombos();
                CargarAdopciones();
            }
        }

        private void CargarCombos()
        {
            ddlSolicitudes.DataSource = dao.ListarSolicitudesDisponibles();
            ddlSolicitudes.DataTextField = "DescripcionCombo";
            ddlSolicitudes.DataValueField = "Id";
            ddlSolicitudes.DataBind();

            ddlMascotasAdop.DataSource = dao.ListarMascotas();
            ddlMascotasAdop.DataTextField = "Nombre";
            ddlMascotasAdop.DataValueField = "ID";
            ddlMascotasAdop.DataBind();
        }

        private void CargarAdopciones(string filtro = "")
        {
            gvAdopciones.DataSource = dao.ListarAdopcionesCompletas(filtro);
            gvAdopciones.DataBind();
        }

        protected void btnRegistrarAdopcion_Click(object sender, EventArgs e)
        {
            if (ddlSolicitudes.Items.Count == 0 || ddlMascotasAdop.Items.Count == 0)
            {
                ClientScript.RegisterStartupScript(GetType(), "val", "alert('No hay solicitudes pendientes o mascotas disponibles para asignar.');", true);
                return;
            }

            int solicitudId = int.Parse(ddlSolicitudes.SelectedValue);
            int mascotaId = int.Parse(ddlMascotasAdop.SelectedValue);

            if (dao.RegistrarAdopcionManual(solicitudId, mascotaId, out string rutaPdf))
            {
                CargarCombos();
                CargarAdopciones();
                ClientScript.RegisterStartupScript(GetType(), "ins",
                    $"alert('Adopción registrada y contrato PDF generado.'); window.open('{ResolveUrl(rutaPdf)}', '_blank');", true);
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            CargarAdopciones(txtBuscar.Text.Trim());
        }

        protected void btnMostrarTodos_Click(object sender, EventArgs e)
        {
            txtBuscar.Text = "";
            CargarAdopciones();
        }

        protected void gvAdopciones_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddl = (DropDownList)e.Row.FindControl("ddlEstadoSeg");
                if (ddl != null)
                {
                    string estadoActual = DataBinder.Eval(e.Row.DataItem, "EstadoSeguimiento").ToString();
                    if (ddl.Items.FindByValue(estadoActual) != null)
                    {
                        ddl.SelectedValue = estadoActual;
                    }
                }
            }
        }

        protected void gvAdopciones_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int idAdopcion = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "GuardarEstado")
            {
                GridViewRow fila = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                DropDownList ddl = (DropDownList)fila.FindControl("ddlEstadoSeg");

                if (ddl != null && dao.ActualizarEstadoAdopcion(idAdopcion, ddl.SelectedValue))
                {
                    CargarAdopciones(txtBuscar.Text.Trim());
                    ClientScript.RegisterStartupScript(GetType(), "ok", "alert('Estado de seguimiento actualizado.');", true);
                }
            }
            else if (e.CommandName == "VerEvidencias")
            {
                ViewState["AdopcionSeleccionada"] = idAdopcion;
                pnlEvidencias.Visible = true;
                gvEvidencias.DataSource = dao.ListarSeguimientosPorAdopcion(idAdopcion);
                gvEvidencias.DataBind();
            }
            else if (e.CommandName == "Eliminar")
            {
                if (dao.EliminarAdopcion(idAdopcion))
                {
                    pnlEvidencias.Visible = false;
                    CargarCombos();
                    CargarAdopciones(txtBuscar.Text.Trim());
                    ClientScript.RegisterStartupScript(GetType(), "del", "alert('Adopción eliminada y mascota liberada nuevamente.');", true);
                }
            }
        }

        protected void gvEvidencias_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Revisar")
            {
                int idSeg = Convert.ToInt32(e.CommandArgument);
                GridViewRow fila = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                TextBox txtObs = (TextBox)fila.FindControl("txtObsAdmin");

                if (dao.MarcarSeguimientoRevisado(idSeg, txtObs.Text.Trim()))
                {
                    int idAdop = Convert.ToInt32(ViewState["AdopcionSeleccionada"]);
                    gvEvidencias.DataSource = dao.ListarSeguimientosPorAdopcion(idAdop);
                    gvEvidencias.DataBind();
                    CargarAdopciones(txtBuscar.Text.Trim());
                    ClientScript.RegisterStartupScript(GetType(), "rev", "alert('Evidencia marcada como revisada.');", true);
                }
            }
        }

        public string GetCssEstadoSeguimiento(string estado)
        {
            switch (estado)
            {
                case "Activo":
                    return "badge-estado badge-activo";
                case "Completado":
                    return "badge-estado badge-completado";
                case "Incumplido":
                    return "badge-estado badge-incumplido";
                default:
                    return "badge-estado badge-activo";
            }
        }

        protected void btnCerrarEvidencias_Click(object sender, EventArgs e)
        {
            pnlEvidencias.Visible = false;
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("formAdmin.aspx");
        }
    }
}