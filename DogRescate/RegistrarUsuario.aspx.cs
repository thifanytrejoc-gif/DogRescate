using System;
using System.IO;
using System.Web.UI;

namespace DogRescate
{
    public partial class RegistrarUsuario : System.Web.UI.Page
    {
        private usuarioDAO objUsuario = new usuarioDAO();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Reg_Nombre"] != null) txtNombre.Text = Session["Reg_Nombre"].ToString();
                if (Session["Reg_Dni"] != null) txtDni.Text = Session["Reg_Dni"].ToString();
                if (Session["Reg_Usuario"] != null) txtUsuario.Text = Session["Reg_Usuario"].ToString();
                if (Session["Reg_Pass"] != null)
                {
                    txtContraseña.Attributes["value"] = Session["Reg_Pass"].ToString();
                    txtVerificar.Attributes["value"] = Session["Reg_Pass"].ToString();
                }

                if (Session["TempFotoRuta"] != null && Session["TempVectorFacial"] != null)
                {
                    lblEstadoBiometria.Text = "Foto guardada";
                    lblEstadoBiometria.Style["display"] = "inline-block";
                }
            }
        }

        protected void btnIrCaptura_Click(object sender, EventArgs e)
        {
            Session["Reg_Nombre"] = txtNombre.Text;
            Session["Reg_Dni"] = txtDni.Text;
            Session["Reg_Usuario"] = txtUsuario.Text;
            Session["Reg_Pass"] = txtContraseña.Text;

            Response.Redirect("capturaRostro.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                if (objUsuario.ExisteUsuarioODni(txtUsuario.Text.Trim(), txtDni.Text.Trim()))
                {
                    Response.Write("<script>alert('El nombre de usuario o DNI ya están registrados.');</script>");
                    return;
                }

                string rutaFotoBD = null;
                string vectorFacialBD = null;

                if (Session["TempFotoRuta"] != null && Session["TempVectorFacial"] != null)
                {
                    rutaFotoBD = Session["TempFotoRuta"].ToString();
                    vectorFacialBD = Session["TempVectorFacial"].ToString();
                }
                else if (fuFoto.HasFile)
                {
                    string extension = Path.GetExtension(fuFoto.FileName).ToLower();
                    if (extension == ".jpg" || extension == ".png" || extension == ".jpeg")
                    {
                        string nombreArchivo = txtDni.Text.Trim() + "_" + DateTime.Now.Ticks + extension;
                        string rutaServidor = Server.MapPath("~/img/rostros/");

                        if (!Directory.Exists(rutaServidor))
                        {
                            Directory.CreateDirectory(rutaServidor);
                        }

                        fuFoto.SaveAs(Path.Combine(rutaServidor, nombreArchivo));
                        rutaFotoBD = "~/img/rostros/" + nombreArchivo;
                    }
                }

                objUsuario.InsertarUsuario(
                    txtNombre.Text.Trim(),
                    txtDni.Text.Trim(),
                    txtUsuario.Text.Trim(),
                    txtContraseña.Text,
                    rutaFotoBD,
                    vectorFacialBD
                );

                Session.Remove("Reg_Nombre");
                Session.Remove("Reg_Dni");
                Session.Remove("Reg_Usuario");
                Session.Remove("Reg_Pass");
                Session.Remove("TempFotoRuta");
                Session.Remove("TempVectorFacial");

                Response.Write("<script>alert('¡Usuario registrado con éxito!'); window.location='login.aspx';</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error al registrar: " + ex.Message.Replace("'", "") + "');</script>");
            }
        }
    }
}