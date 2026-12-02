using System;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DogRescate
{
    public partial class gestionarUsuarios : System.Web.UI.Page
    {

        private usuarioDAO objUsuarioClass = new usuarioDAO();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarUsuarios();
            }
        }
        private Control BuscarControlRecursivo(Control raiz, string idControl)
        {
            if (raiz.ID == idControl)
                return raiz;

            foreach (Control hijo in raiz.Controls)
            {
                Control encontrado = BuscarControlRecursivo(hijo, idControl);
                if (encontrado != null)
                    return encontrado;
            }
            return null;
        }
        private void CargarUsuarios(string filtro = "")
        {
            GridView tablaUsuarios = (GridView)BuscarControlRecursivo(this, "gvUsuarios");

            if (tablaUsuarios == null)
            {
                throw new Exception("No se encontró ningún GridView con ID='gvUsuarios' en gestionarUsuarios.aspx.");
            }

            var listaBD = objUsuarioClass.ListaUsuarios();
            string dniActual = Convert.ToString(Session["dni"]);

            if (!string.IsNullOrWhiteSpace(filtro))
            {
                filtro = filtro.ToLower();
                listaBD = listaBD.Where(u =>
                    (u.NombreCompleto != null && u.NombreCompleto.ToLower().Contains(filtro)) ||
                    (u.Usuario != null && u.Usuario.ToLower().Contains(filtro)) ||
                    (u.Dni != null && u.Dni.Contains(filtro))
                ).ToList();
            }

            var datosParaTabla = listaBD.Select(u => new
            {
                FotoUrl = !string.IsNullOrWhiteSpace(u.FotoRuta)
               ? ResolveUrl(u.FotoRuta)
               : ResolveUrl("~/icon1.PNG"),
                Nombre = u.NombreCompleto,
                Usuario = u.Usuario,
                DNI = u.Dni,
                Rol = u.Rol != null ? u.Rol.ToUpper() : "USUARIO",
                FechaRegistro = u.FechaRegistro != DateTime.MinValue ? u.FechaRegistro.ToString("dd/MM/yyyy") : "-",
                EsActual = (!string.IsNullOrEmpty(dniActual) && u.Dni == dniActual) ? "True" : "False"
            }).ToList();

            tablaUsuarios.DataSource = datosParaTabla;
            tablaUsuarios.DataBind();
        }

        protected void gvUsuarios_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddlRol = (DropDownList)e.Row.FindControl("ddlRol");
                if (ddlRol != null)
                {
                    string rolActual = DataBinder.Eval(e.Row.DataItem, "Rol").ToString().ToLower();
                    if (ddlRol.Items.FindByValue(rolActual) != null)
                    {
                        ddlRol.SelectedValue = rolActual;
                    }
                }
            }
        }
        protected void gvUsuarios_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string dniUsuario = e.CommandArgument.ToString();

            if (e.CommandName == "Guardar")
            {
                GridViewRow fila = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                DropDownList ddlRol = (DropDownList)fila.FindControl("ddlRol");

                if (ddlRol != null)
                {
                    string nuevoRol = ddlRol.SelectedValue;
                    bool actualizado = objUsuarioClass.ActualizarRol(dniUsuario, nuevoRol);

                    if (actualizado)
                    {
                        CargarUsuarios(txtBuscar.Text.Trim());
                        ClientScript.RegisterStartupScript(GetType(), "ok", "alert('Rol actualizado correctamente.');", true);
                    }
                }
            }
            else if (e.CommandName == "Eliminar")
            {
                bool eliminado = objUsuarioClass.EliminarUsuario(dniUsuario);

                if (eliminado)
                {
                    CargarUsuarios(txtBuscar.Text.Trim());
                    ClientScript.RegisterStartupScript(GetType(), "del", "alert('Usuario eliminado de la base de datos.');", true);
                }
            }
        }


        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            CargarUsuarios(txtBuscar.Text.Trim());

        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("formAdmin.aspx");
        }
    }
}

