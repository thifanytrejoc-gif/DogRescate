using System;
using System.IO;
using System.Web;
using System.Web.Hosting;
using System.Web.Services;

namespace DogRescate
{
    public partial class capturaRostro : System.Web.UI.Page
    {
        [WebMethod(EnableSession = true)]
        public static object GuardarBiometria(string fotoBase64, string vectorJson)
        {
            try
            {
                string carpeta = HostingEnvironment.MapPath("~/img/rostros/");
                Directory.CreateDirectory(carpeta);

                string nombreArchivo = $"rostro_temp_{DateTime.Now.Ticks}.jpg";
                string rutaRelativa = $"~/img/rostros/{nombreArchivo}";

                string base64Limpio = fotoBase64.Substring(fotoBase64.IndexOf(',') + 1);
                byte[] bytesImagen = Convert.FromBase64String(base64Limpio);
                File.WriteAllBytes(Path.Combine(carpeta, nombreArchivo), bytesImagen);

                HttpContext.Current.Session["TempFotoRuta"] = rutaRelativa;
                HttpContext.Current.Session["TempVectorFacial"] = vectorJson;

                if (HttpContext.Current.Session["UsuarioId"] != null)
                {
                    int idUsuario = Convert.ToInt32(HttpContext.Current.Session["UsuarioId"]);
                    usuarioDAO dao = new usuarioDAO();
                    dao.GuardarBiometriaUsuario(idUsuario, rutaRelativa, vectorJson);
                }

                return new { exito = true };
            }
            catch (Exception ex)
            {
                return new { exito = false, mensaje = ex.Message };
            }
        }
    }
}