using System;

namespace DogRescate
{
    public partial class FormularioAdopcion : System.Web.UI.Page
    {
        private usuarioDAO objSolicitudDAO = new usuarioDAO();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usuario"] == null)
            {
                Response.Redirect("~/Login.aspx?returnUrl=" + Server.UrlEncode("FormularioAdopcion.aspx" + Request.Url.Query));
                return;
            }

            if (Session["Solicitud"] != null)
            {
                Response.Redirect("~/formUser.aspx");
                return;
            }

            if (IsPostBack) return;

            int id;
            Perro perro = int.TryParse(Request.QueryString["id"], out id) ? CatalogoPerros.Buscar(id) : null;

            if (perro == null)
            {
                Response.Redirect("~/Mascotas.aspx");
                return;
            }

            ViewState["perroId"] = perro.Id;
            lblNombrePerro.Text = perro.Nombre;
            lblIdPerro.Text = perro.Id.ToString("00");
            imgPerro.ImageUrl = "~/" + perro.Foto;
            imgPerro.AlternateText = perro.Nombre;

            txtNombreUsuario.Text = Convert.ToString(Session["usuario"]);
            txtEmailUsuario.Text = Convert.ToString(Session["email"]);
            txtTelefonoUsuario.Text = Convert.ToString(Session["telefono"]);

            bool verificado = Session["IdentidadVerificada"] != null && (bool)Session["IdentidadVerificada"];
            txtEstadoFacial.Text = verificado ? "Verificado" : "Pendiente";
        }

        protected void btnEnviarSolicitud_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtMotivo.Text))
            {
                lblError.Text = "Cuéntanos por qué quieres adoptar a este perrito antes de enviar la solicitud.";
                lblError.Visible = true;
                return;
            }

            int perroId = (int)ViewState["perroId"];
            Perro perro = CatalogoPerros.Buscar(perroId);
            string codigoSolicitud = "#AD-" + perroId.ToString("0000");

            bool verificado = Session["IdentidadVerificada"] != null && (bool)Session["IdentidadVerificada"];
            string dniUsuario = Session["dni"] != null ? Session["dni"].ToString() : "00000000";
            string userLogin = Session["userLogin"] != null ? "@" + Session["userLogin"].ToString() : "@" + txtNombreUsuario.Text.Split(' ')[0].ToLower();

            string horasSolo = (ddlHorasSolo != null) ? ddlHorasSolo.SelectedValue : "0h";

            SolicitudesAdopcion nuevaBD = new SolicitudesAdopcion
            {
                CodigoSolicitud = codigoSolicitud,
                DniSolicitante = dniUsuario,
                NombreAdoptante = txtNombreUsuario.Text.Trim(),
                UsuarioAdoptante = userLogin,
                CorreoElectronico = string.IsNullOrWhiteSpace(txtEmailUsuario.Text) ? "sin-correo@dogrescate.org" : txtEmailUsuario.Text.Trim(),
                Telefono = string.IsNullOrWhiteSpace(txtTelefonoUsuario.Text) ? "000000000" : txtTelefonoUsuario.Text.Trim(),
                CodigoMascota = "#" + perroId.ToString("00"),
                NombreMascota = perro.Nombre,
                TipoVivienda = ddlTipoVivienda.SelectedItem.Text,
                HorasSolo = horasSolo,
                TieneOtrasMascotas = ddlOtrasMascotas.SelectedItem.Text,
                Motivacion = txtMotivo.Text.Trim(),
                IdentidadVerificada = verificado,
                ContratoFirmado = false,
                Estado = verificado ? "Verificado" : "Pendiente de Escaneo",
                ObservacionAccion = verificado ? "Falta firmar contrato" : "—",
                FechaSolicitud = DateTime.Now
            };

            string resultado = objSolicitudDAO.RegistrarSolicitud(nuevaBD);

            if (resultado != "OK")
            {
                lblError.Text = "Error SQL: " + resultado;
                lblError.Visible = true;
                return;
            }

            Session["Solicitud"] = new Solicitud
            {
                Id = codigoSolicitud,
                PerroId = perroId,
                Mascota = perro.Nombre,
                Fecha = DateTime.Now,
                Vivienda = ddlTipoVivienda.SelectedValue,
                OtrasMascotas = ddlOtrasMascotas.SelectedValue,
                Motivo = txtMotivo.Text.Trim()
            };

            Response.Redirect("~/formUser.aspx");
        }
    }

}