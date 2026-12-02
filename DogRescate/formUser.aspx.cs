using DogRescate;
using System;
using System.IO;
using System.Linq;

namespace perros
{
    public partial class formUser : System.Web.UI.Page
    {
        protected bool IdentidadOk { get; set; }
        protected bool ContratoOk { get; set; }
        protected string EstadoSolicitudActual { get; set; } = "Pendiente";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usuario"] == null)
            {
                Response.Redirect("~/Login.aspx?returnUrl=formUser.aspx");
                return;
            }

            usuarioDAO dao = new usuarioDAO();
            string usuarioLogueado = Convert.ToString(Session["usuario"]).Trim();

            var solBD = dao.ObtenerUltimaSolicitudUsuario(usuarioLogueado);
            var s = Session["Solicitud"] as Solicitud;

            bool tieneSolicitud = (solBD != null || s != null);
            pnlSeguimiento.Visible = tieneSolicitud;
            pnlSinSolicitud.Visible = !tieneSolicitud;

            if (!tieneSolicitud)
            {
                rptElegir.DataSource = CatalogoPerros.Todos();
                rptElegir.DataBind();
                lblSubtitulo.Text = "Aún no tienes ninguna solicitud en curso.";
            }
            else
            {
                lblSubtitulo.Text = "Este es el estado actual de tu proceso de adopción.";
            }

            if (!IsPostBack)
            {
                lblNombreUsuario.Text = usuarioLogueado;
                txtEmail.Text = Convert.ToString(Session["email"]);
                txtTelefono.Text = Convert.ToString(Session["telefono"]);
                txtDireccion.Text = Convert.ToString(Session["direccion"]);

                if (solBD != null)
                {
                    lblMascotaSolicitud.Text = solBD.NombreMascota;
                    lblIdSolicitud.Text = solBD.CodigoSolicitud;
                    lblFechaSolicitud.Text = solBD.FechaSolicitud.HasValue
                        ? solBD.FechaSolicitud.Value.ToString("dd/MM/yyyy")
                        : DateTime.Now.ToString("dd/MM/yyyy");
                }
                else if (s != null)
                {
                    lblMascotaSolicitud.Text = s.Mascota;
                    lblIdSolicitud.Text = s.Id;
                    lblFechaSolicitud.Text = s.Fecha.ToString("dd/MM/yyyy");
                }
            }

            string usuarioKey = usuarioLogueado.Replace("@", "").Trim();
            bool rostroValidadoEstaSesion =
                Session["rostroValidado"] is bool && (bool)Session["rostroValidado"] &&
                string.Equals(Convert.ToString(Session["usuarioVerificado"]).Replace("@", "").Trim(),
                              usuarioKey, StringComparison.OrdinalIgnoreCase);

            bool verificada = (solBD != null && solBD.IdentidadVerificada == true);

            if (solBD != null && !verificada && rostroValidadoEstaSesion)
            {
                verificada = dao.ConfirmarIdentidadSolicitud(usuarioLogueado);
            }
            else if (solBD == null && s != null)
            {
                verificada = rostroValidadoEstaSesion;
            }

            bool contratoFirmado = (solBD != null && solBD.ContratoFirmado == true)
                                   || (Session["ContratoFirmado"] is bool && (bool)Session["ContratoFirmado"]);

            string estadoSol = (solBD != null && !string.IsNullOrWhiteSpace(solBD.Estado))
                               ? solBD.Estado.Trim()
                               : "Pendiente";

            IdentidadOk = tieneSolicitud && verificada;
            ContratoOk = IdentidadOk && contratoFirmado;
            EstadoSolicitudActual = estadoSol;

            if (EstadoSolicitudActual == "Aprobado")
            {
                btnCancelarSolicitud.Visible = false;
            }

            Session["IdentidadVerificada"] = IdentidadOk;
            Session["ContratoFirmado"] = ContratoOk;
            Session["EstadoSolicitud"] = EstadoSolicitudActual;

            CargarCompromiso30Dias(usuarioLogueado);
            CargarFotoPerfilUsuario();
        }

        private void CargarCompromiso30Dias(string usuarioLogueado)
        {
            try
            {
                adopcionMedicoDAO daoMed = new adopcionMedicoDAO();
                var adopActiva = daoMed.ObtenerAdopcionActivaUsuario(usuarioLogueado);

                if (adopActiva != null)
                {
                    pnlCompromiso30Dias.Visible = true;
                    hfAdopcionActivaId.Value = adopActiva.Id.ToString();
                    lblCodigoAdopcionActiva.Text = adopActiva.CodigoAdopcion + " (" + adopActiva.NombreMascota + ")";

                    DateTime fin = Convert.ToDateTime(adopActiva.FechaFinSeguimiento);
                    int dias = Math.Max(0, (fin.Date - DateTime.Now.Date).Days);
                    lblFechaLimite30.Text = fin.ToString("dd/MM/yyyy");
                    lblDiasRestantes30.Text = dias + " días restantes";

                    if (adopActiva.PdfConstanciaRuta != null && !string.IsNullOrEmpty(adopActiva.PdfConstanciaRuta.ToString()))
                    {
                        hlDescargarContratoPdf.Visible = true;
                        hlDescargarContratoPdf.NavigateUrl = ResolveUrl(adopActiva.PdfConstanciaRuta.ToString());
                    }
                    else
                    {
                        hlDescargarContratoPdf.Visible = false;
                    }

                    if (!IsPostBack)
                    {
                        rptEvidenciasUsuario.DataSource = daoMed.ListarSeguimientosPorAdopcion(Convert.ToInt32(adopActiva.Id));
                        rptEvidenciasUsuario.DataBind();
                    }
                }
                else
                {
                    pnlCompromiso30Dias.Visible = false;
                }
            }
            catch
            {
                pnlCompromiso30Dias.Visible = false;
            }
        }

        protected void btnEnviarSeguimiento30_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            if (!fuFotoSeguimiento.HasFile)
            {
                Aviso("Por favor selecciona una fotografía actual de tu mascota.");
                return;
            }

            string ext = Path.GetExtension(fuFotoSeguimiento.FileName).ToLowerInvariant();
            string[] permitidas = { ".jpg", ".jpeg", ".png", ".webp" };
            if (!permitidas.Contains(ext))
            {
                Aviso("La foto debe ser JPG, PNG o WEBP.");
                return;
            }

            try
            {
                string carpeta = Server.MapPath("~/FotosSeguimiento/");
                Directory.CreateDirectory(carpeta);

                string archivo = "seg_" + Guid.NewGuid().ToString("N") + ext;
                fuFotoSeguimiento.SaveAs(Path.Combine(carpeta, archivo));
                string rutaVirtual = "~/FotosSeguimiento/" + archivo;

                int adopcionId = Convert.ToInt32(hfAdopcionActivaId.Value);
                adopcionMedicoDAO daoMed = new adopcionMedicoDAO();

                if (daoMed.RegistrarSeguimientoUsuario(adopcionId, txtTestimonioSeguimiento.Text.Trim(), rutaVirtual))
                {
                    txtTestimonioSeguimiento.Text = "";
                    rptEvidenciasUsuario.DataSource = daoMed.ListarSeguimientosPorAdopcion(adopcionId);
                    rptEvidenciasUsuario.DataBind();
                    Aviso("¡Gracias! Tu evidencia fotográfica y testimonio fueron enviados al refugio.");
                }
            }
            catch
            {
                Aviso("No se pudo subir el reporte. Inténtalo nuevamente.");
            }
        }

        protected void btnGuardarDatos_Click(object sender, EventArgs e)
        {
            Session["email"] = txtEmail.Text.Trim();
            Session["telefono"] = txtTelefono.Text.Trim();
            Session["direccion"] = txtDireccion.Text.Trim();
            Aviso("Tus datos se guardaron correctamente.");
        }

        protected void btnCancelarSolicitud_Click(object sender, EventArgs e)
        {
            usuarioDAO dao = new usuarioDAO();
            var solBD = dao.ObtenerUltimaSolicitudUsuario(Convert.ToString(Session["usuario"]));
            if (solBD != null)
            {
                dao.EliminarSolicitud(solBD.Id);
            }

            Session.Remove("Solicitud");
            Session.Remove("IdentidadVerificada");
            Session.Remove("ContratoFirmado");
            Session.Remove("EstadoSolicitud");
            Response.Redirect("~/formUser.aspx");
        }

        protected void btnRegistrarMascota_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string telefono = txtTelefonoRescate.Text.Trim();

            try
            {
                string rutaFoto = null;

                if (fileFotoMascota.HasFile)
                {
                    string extension = Path.GetExtension(fileFotoMascota.FileName).ToLowerInvariant();
                    string[] permitidas = { ".jpg", ".jpeg", ".png", ".webp" };

                    if (!permitidas.Contains(extension))
                    {
                        Aviso("La foto debe ser JPG, PNG o WEBP.");
                        return;
                    }

                    if (fileFotoMascota.PostedFile.ContentLength > 5 * 1024 * 1024)
                    {
                        Aviso("La foto no debe superar los 5 MB.");
                        return;
                    }

                    string carpeta = Server.MapPath("~/FotosRescates/");
                    Directory.CreateDirectory(carpeta);

                    string nombreArchivo = Guid.NewGuid().ToString("N") + extension;
                    fileFotoMascota.SaveAs(Path.Combine(carpeta, nombreArchivo));
                    rutaFoto = "FotosRescates/" + nombreArchivo;
                }

                using (DataClasses1DataContext db = new DataClasses1DataContext())
                {
                    SolicitudesRescate reporte = new SolicitudesRescate
                    {
                        NombreReportante = Convert.ToString(Session["usuario"]),
                        Telefono = telefono,
                        Ubicacion = txtUbicacionMascota.Text.Trim(),
                        Distrito = txtDistritoMascota.Text.Trim(),
                        CantidadPerros = 1,
                        Tamano = ddlTamanoMascota.SelectedValue,
                        CondicionAnimal = ddlCondicionMascota.SelectedValue,
                        Descripcion = "Reporte de mascota encontrada",
                        FechaSolicitud = TimeZoneInfo.ConvertTimeBySystemTimeZoneId(DateTime.UtcNow, "SA Pacific Standard Time"),
                        Prioridad = "Normal",
                        Estado = "Pendiente",
                        Raza = txtRazaMascota.Text.Trim(),
                        EdadAproximada = txtEdadMascota.Text.Trim(),
                        Genero = ddlGeneroMascota.SelectedValue,
                        Foto = rutaFoto
                    };

                    db.SolicitudesRescate.InsertOnSubmit(reporte);
                    db.SubmitChanges();
                }

                txtRazaMascota.Text = "";
                txtEdadMascota.Text = "";
                txtUbicacionMascota.Text = "";
                txtDistritoMascota.Text = "";
                txtTelefonoRescate.Text = "";

                ddlTamanoMascota.ClearSelection();
                ddlGeneroMascota.ClearSelection();
                ddlCondicionMascota.ClearSelection();

                Aviso("¡Tu reporte fue enviado correctamente! El albergue lo revisará.");
            }
            catch (Exception)
            {
                Aviso("No se pudo guardar el reporte. Inténtalo nuevamente.");
            }
        }

        private void CargarFotoPerfilUsuario()
        {
            string fotoPorDefecto = "https://static.vecteezy.com/system/resources/previews/057/705/033/large_2x/portrait-of-a-young-man-smiling-on-grey-background-free-photo.jpg";

            try
            {
                usuarioDAO dao = new usuarioDAO();
                Usuarios usuarioActual = null;

                if (Session["UsuarioId"] != null)
                {
                    int id = Convert.ToInt32(Session["UsuarioId"]);
                    usuarioActual = dao.ListaUsuarios().FirstOrDefault(u => u.Id == id);
                }
                else if (Session["usuario"] != null)
                {
                    string datoSesion = Session["usuario"].ToString().Trim();
                    usuarioActual = dao.ListaUsuarios().FirstOrDefault(u =>
                        u.Usuario.Equals(datoSesion, StringComparison.OrdinalIgnoreCase) ||
                        u.NombreCompleto.Equals(datoSesion, StringComparison.OrdinalIgnoreCase)
                    );
                }

                if (usuarioActual != null && !string.IsNullOrWhiteSpace(usuarioActual.FotoRuta))
                {
                    imgFotoPerfil.ImageUrl = ResolveUrl(usuarioActual.FotoRuta);
                }
                else
                {
                    imgFotoPerfil.ImageUrl = fotoPorDefecto;
                }
            }
            catch (Exception)
            {
                imgFotoPerfil.ImageUrl = fotoPorDefecto;
            }
        }

        private void Aviso(string mensaje)
        {
            string js = "alert('" + mensaje.Replace("'", "\\'") + "');";
            ClientScript.RegisterStartupScript(GetType(), "aviso", js, true);
        }
    }
}