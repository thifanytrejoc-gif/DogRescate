using DogRescate;
using System;

namespace perros
{
    public partial class Login : System.Web.UI.Page
    {
        private usuarioDAO objUsuarioClass = new usuarioDAO();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["usuario"] != null)
            {
                Response.Redirect(Convert.ToString(Session["rol"]).ToLower() == "admin"
                    ? "~/formAdmin.aspx"
                    : "~/formUser.aspx");
            }
        }

        protected void btnIniciarSesion_Click(object sender, EventArgs e)
        {
            string user = txtUsuario.Text.Trim();
            string pass = txtContrasena.Text;

            if (user == "admin" && pass == "123")
            {
                Session["usuario"] = "Administrador";
                Session["email"] = "admin@dogrescate.com";
                Session["telefono"] = "";
                Session["rol"] = "admin";

                Response.Redirect("~/formAdmin.aspx");
                return; 
            }

            Usuarios objUsuarioBD = objUsuarioClass.ValidarLogin(user, pass);

            if (objUsuarioBD != null)
            {
                Session["id"] = objUsuarioBD.Id;
                Session["usuario"] = objUsuarioBD.NombreCompleto;
                Session["dni"] = objUsuarioBD.Dni;
                Session["foto"] = objUsuarioBD.FotoRuta;

                string rol = objUsuarioBD.Rol != null ? objUsuarioBD.Rol.ToLower() : "user";
                Session["rol"] = rol;

                if (rol == "admin")
                {
                    Response.Redirect("~/formAdmin.aspx");
                }
                else
                {
                    string ret = Request.QueryString["returnUrl"];
                    if (EsRutaLocal(ret))
                        Response.Redirect("~/" + ret.TrimStart('/'));
                    else
                        Response.Redirect("~/formUser.aspx");
                }
            }
            else
            {
                ClientScript.RegisterStartupScript(GetType(), "err",
                    "alert('Usuario o contraseña incorrectos.');", true);
            }
        }

        private bool EsRutaLocal(string url)
        {
            return !string.IsNullOrEmpty(url)
                && !url.Contains("://")
                && !url.StartsWith("//")
                && !url.StartsWith("\\");
        }
    }
}