using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;

namespace DogRescate
{
    public partial class validacionRostro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["usuario"] != null && Request.QueryString["origen"] == "perfil")
            {
                var sol = new usuarioDAO().ObtenerUltimaSolicitudUsuario(Convert.ToString(Session["usuario"]));
                if (sol != null && sol.IdentidadVerificada == true)
                {
                    Response.Redirect("~/formUser.aspx");
                }
            }
        }

        private static Usuarios UsuarioDeSesion(usuarioDAO dao)
        {
            if (HttpContext.Current.Session["usuario"] == null) return null;
            string sesion = HttpContext.Current.Session["usuario"].ToString().Trim();
            string sinArroba = sesion.Replace("@", "");
            return dao.ListaUsuarios().Find(u =>
                u.Usuario.Equals(sinArroba, StringComparison.OrdinalIgnoreCase) ||
                u.NombreCompleto.Equals(sesion, StringComparison.OrdinalIgnoreCase));
        }

        [WebMethod(EnableSession = true)]
        public static object ObtenerVectores(bool desdePerfil = false)
        {
            var lista = new List<object>();
            JavaScriptSerializer js = new JavaScriptSerializer();

            try
            {
                usuarioDAO dao = new usuarioDAO();
                IEnumerable<Usuarios> usuariosConRostro = dao.ObtenerUsuariosConBiometria();

                if (desdePerfil)
                {
                    var yo = UsuarioDeSesion(dao);
                    usuariosConRostro = yo == null
                        ? new List<Usuarios>()
                        : usuariosConRostro.Where(x => x.Id == yo.Id).ToList();
                }

                foreach (var u in usuariosConRostro)
                {
                    float[] vector = js.Deserialize<float[]>(u.VectorFacial);

                    if (vector != null && vector.Length == 128)
                    {
                        lista.Add(new
                        {
                            nombre = u.Usuario,
                            vector = vector
                        });
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error al leer vectores de BD: " + ex.Message);
            }

            return lista;
        }

        [WebMethod(EnableSession = true)]
        public static object ObtenerFotoSinVector()
        {
            try
            {
                var u = UsuarioDeSesion(new usuarioDAO());
                if (u == null) return null;
                if (!string.IsNullOrWhiteSpace(u.VectorFacial)) return null;
                if (string.IsNullOrWhiteSpace(u.FotoRuta)) return null;

                string ruta = u.FotoRuta.Trim();
                if (ruta.StartsWith("http", StringComparison.OrdinalIgnoreCase)) return null;
                if (!ruta.StartsWith("~/")) ruta = "~/" + ruta.TrimStart('/');

                return new { nombre = u.Usuario, url = VirtualPathUtility.ToAbsolute(ruta) };
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error ObtenerFotoSinVector: " + ex.Message);
                return null;
            }
        }

        [WebMethod(EnableSession = true)]
        public static object GuardarVectorDesdeFoto(string vectorJson)
        {
            try
            {
                usuarioDAO dao = new usuarioDAO();
                var u = UsuarioDeSesion(dao);
                if (u == null || !string.IsNullOrWhiteSpace(u.VectorFacial))
                {
                    return new { ok = false };
                }

                float[] vector = new JavaScriptSerializer().Deserialize<float[]>(vectorJson);
                if (vector == null || vector.Length != 128) return new { ok = false };

                return new { ok = dao.GuardarVectorUsuario(u.Usuario, vectorJson) };
            }
            catch (Exception)
            {
                return new { ok = false };
            }
        }

        [WebMethod(EnableSession = true)]
        public static void MarcarVerificado()
        {
            System.Web.HttpContext.Current.Session["IdentidadVerificada"] = true;
        }

        [WebMethod(EnableSession = true)]
        public static object ProcesarVerificacion(string usuarioDetectado, bool desdePerfil = false)
        {
            if (string.IsNullOrEmpty(usuarioDetectado) || usuarioDetectado.ToLower() == "unknown")
            {
                return new { ok = false, error = "Rostro no reconocido en el sistema." };
            }

            usuarioDAO dao = new usuarioDAO();
            string objetivo = usuarioDetectado;

            if (desdePerfil)
            {
                var yo = UsuarioDeSesion(dao);
                if (yo == null)
                {
                    return new { ok = false, error = "Tu sesión no es válida. Inicia sesión de nuevo." };
                }
                if (!yo.Usuario.Equals(usuarioDetectado, StringComparison.OrdinalIgnoreCase))
                {
                    return new { ok = false, error = "El rostro detectado no coincide con tu cuenta actual." };
                }
                objetivo = yo.Usuario;
            }

            dao.ConfirmarIdentidadSolicitud(objetivo);

            HttpContext.Current.Session["rostroValidado"] = true;
            HttpContext.Current.Session["usuarioVerificado"] = objetivo;
            HttpContext.Current.Session["IdentidadVerificada"] = true;

            return new { ok = true, error = "" };
        }
    }
}
