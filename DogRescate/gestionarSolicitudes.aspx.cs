using System;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DogRescate
{
    public partial class gestionarSolicitudes : System.Web.UI.Page
    {
        private usuarioDAO objDAO = new usuarioDAO();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarSolicitudes();
            }
        }
        private void CargarSolicitudes()
        {
            GridView tabla = (GridView)this.FindControl("gvSolicitudes");
            if (tabla == null) return;

            var listaBD = objDAO.ListarSolicitudes();

            var datosParaTabla = listaBD.Select(s => new
            {
                Id = s.Id,
                Codigo = s.CodigoSolicitud,
                NombreAdoptante = s.NombreAdoptante,
                UsuarioAdoptante = s.UsuarioAdoptante,
                DNI = s.DniSolicitante,
                NombreMascota = s.NombreMascota,
                Vivienda = s.TipoVivienda,
                HorasSolo = s.HorasSolo,
                Identidad = s.IdentidadVerificada ?? false,
                Contrato = s.ContratoFirmado ?? false,
                Estado = s.Estado,
                Fecha = s.FechaSolicitud.HasValue ? s.FechaSolicitud.Value.ToString("dd/MM/yyyy HH:mm") : "-"
            }).ToList();

            tabla.DataSource = datosParaTabla;
            tabla.DataBind();
        }
        protected void gvSolicitudes_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddlEstado = (DropDownList)e.Row.FindControl("ddlEstado");
                if (ddlEstado != null)
                {
                    string estadoActual = DataBinder.Eval(e.Row.DataItem, "Estado").ToString();
                    if (ddlEstado.Items.FindByValue(estadoActual) != null)
                    {
                        ddlEstado.SelectedValue = estadoActual;
                    }
                }
            }
        }
        protected void gvSolicitudes_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int idSolicitud = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Guardar")
            {
                GridViewRow fila = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                DropDownList ddlEstado = (DropDownList)fila.FindControl("ddlEstado");

                if (ddlEstado != null)
                {
                    bool actualizado = objDAO.ActualizarEstadoSolicitud(idSolicitud, ddlEstado.SelectedValue);
                    if (actualizado)
                    {
                        CargarSolicitudes();
                        ClientScript.RegisterStartupScript(GetType(), "ok", "alert('Estado de solicitud actualizado en la base de datos.');", true);
                    }
                }
            }
            else if (e.CommandName == "Eliminar")
            {
                bool eliminado = objDAO.EliminarSolicitud(idSolicitud);
                if (eliminado)
                {
                    CargarSolicitudes();
                    ClientScript.RegisterStartupScript(GetType(), "del", "alert('Solicitud eliminada de la base de datos.');", true);
                }
            }
        }

        public string GetCssEstado(string estado)
        {
            switch (estado)
            {
                case "Pendiente de Escaneo":
                    return "badge-estado badge-pendiente";
                case "Aprobado":
                    return "badge-estado badge-aprobado";
                case "Verificado":
                    return "badge-estado badge-verificado";
                default:
                    return "badge-estado";
            }
        }


        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("formAdmin.aspx");
        }
    }
}