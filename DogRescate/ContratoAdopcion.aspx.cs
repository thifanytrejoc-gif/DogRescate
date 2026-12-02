using System;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using iTextSharp.text;
using iTextSharp.text.pdf;

namespace DogRescate
{
    public partial class ContratoAdopcion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usuario"] == null)
            {
                Response.Redirect("~/Login.aspx?returnUrl=ContratoAdopcion.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarDatosSolicitud();
            }
        }

        private void CargarDatosSolicitud()
        {
            string usuarioLogueado = Convert.ToString(Session["usuario"]).Trim();

            using (var db = new DataClasses1DataContext())
            {
                var sol = db.SolicitudesAdopcion
                            .Where(s => s.UsuarioAdoptante == usuarioLogueado || s.NombreAdoptante == usuarioLogueado)
                            .OrderByDescending(s => s.Id)
                            .FirstOrDefault();

                if (sol == null)
                {
                    Response.Redirect("~/formUser.aspx");
                    return;
                }

                if (sol.ContratoFirmado == true)
                {
                    MostrarPanelCompletado(sol.CodigoSolicitud, sol.NombreMascota, sol.NombreAdoptante, DateTime.Now);
                    return;
                }

                lblMascota.Text = sol.NombreMascota;
                lblCodigoSolicitud.Text = "#" + sol.CodigoSolicitud;
                lblNombreAdoptante.Text = sol.NombreAdoptante;
                txtFirmaNombre.Text = sol.NombreAdoptante;
                txtFechaFirma.Text = DateTime.Now.ToString("dd/MM/yyyy");
            }
        }

        protected void btnFirmarContrato_Click(object sender, EventArgs e)
        {
            if (!chkAceptoAcuerdo.Checked)
            {
                ClientScript.RegisterStartupScript(GetType(), "val", "alert('Debes marcar la casilla de aceptación del contrato.');", true);
                return;
            }

            if (string.IsNullOrWhiteSpace(txtFirmaNombre.Text))
            {
                ClientScript.RegisterStartupScript(GetType(), "firma", "alert('Por favor escribe tu nombre completo para la firma digital.');", true);
                return;
            }

            string usuarioLogueado = Convert.ToString(Session["usuario"]).Trim();

            using (var db = new DataClasses1DataContext())
            {
                var sol = db.SolicitudesAdopcion
                            .Where(s => s.UsuarioAdoptante == usuarioLogueado || s.NombreAdoptante == usuarioLogueado)
                            .OrderByDescending(s => s.Id)
                            .FirstOrDefault();

                if (sol != null)
                {
                    sol.ContratoFirmado = true;
                    db.SubmitChanges();

                    Session["ContratoFirmado"] = true;

                    MostrarPanelCompletado(
                        sol.CodigoSolicitud,
                        sol.NombreMascota,
                        txtFirmaNombre.Text.Trim(),
                        DateTime.Now
                    );
                }
            }
        }

        private void MostrarPanelCompletado(string codigo, string mascota, string adoptante, DateTime fecha)
        {
            pnlContrato.Visible = false;
            pnlCompletado.Visible = true;

            lblResCodigo.Text = "#" + codigo;
            lblResMascota.Text = mascota;
            lblResAdoptante.Text = adoptante;
            lblResFecha.Text = fecha.ToString("dd/MM/yyyy HH:mm");
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/formUser.aspx");
        }

        protected void btnDescargarPdf_Click(object sender, EventArgs e)
        {
            string codigo = string.IsNullOrWhiteSpace(lblResCodigo.Text) ? lblCodigoSolicitud.Text : lblResCodigo.Text;
            string mascota = string.IsNullOrWhiteSpace(lblResMascota.Text) ? lblMascota.Text : lblResMascota.Text;
            string adoptante = string.IsNullOrWhiteSpace(lblResAdoptante.Text) ? txtFirmaNombre.Text : lblResAdoptante.Text;
            string fecha = string.IsNullOrWhiteSpace(lblResFecha.Text) ? txtFechaFirma.Text : lblResFecha.Text;

            using (MemoryStream ms = new MemoryStream())
            {
                Document doc = new Document(PageSize.A4, 48f, 48f, 48f, 48f);
                PdfWriter.GetInstance(doc, ms);
                doc.Open();

                // Paleta institucional
                BaseColor colorNaranja = new BaseColor(242, 101, 34);
                BaseColor colorOscuro = new BaseColor(15, 23, 42);
                BaseColor colorGris = new BaseColor(100, 116, 139);
                BaseColor colorFondoSuave = new BaseColor(248, 250, 252);
                BaseColor colorBorde = new BaseColor(226, 232, 240);

                Font fMarca = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 18, colorNaranja);
                Font fTitulo = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 15, colorOscuro);
                Font fSubtitulo = FontFactory.GetFont(FontFactory.HELVETICA, 10, colorGris);
                Font fSeccion = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 11, colorNaranja);
                Font fLabel = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 10, colorGris);
                Font fValor = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 10, colorOscuro);
                Font fTexto = FontFactory.GetFont(FontFactory.HELVETICA, 9.5f, colorOscuro);

                Paragraph pMarca = new Paragraph("DOG RESCATE", fMarca);
                doc.Add(pMarca);

                Paragraph pTitulo = new Paragraph("COMPROBANTE DE CONTRATO DE ADOPCIÓN RESPONSABLE", fTitulo);
                pTitulo.SpacingBefore = 4f;
                doc.Add(pTitulo);

                Paragraph pSub = new Paragraph("Albergue y Plataforma Digital de Adopción · Lima, Perú", fSubtitulo);
                pSub.SpacingAfter = 18f;
                doc.Add(pSub);

                PdfPTable tablaDatos = new PdfPTable(2);
                tablaDatos.WidthPercentage = 100f;
                tablaDatos.SetWidths(new float[] { 38f, 62f });
                tablaDatos.SpacingAfter = 20f;

                AgregarFilaComprobante(tablaDatos, "Código de Solicitud:", codigo, fLabel, fValor, colorFondoSuave, colorBorde);
                AgregarFilaComprobante(tablaDatos, "Mascota Solicitada:", mascota, fLabel, fValor, BaseColor.WHITE, colorBorde);
                AgregarFilaComprobante(tablaDatos, "Adoptante Firmante:", adoptante, fLabel, fValor, colorFondoSuave, colorBorde);
                AgregarFilaComprobante(tablaDatos, "Fecha de Suscripción:", fecha, fLabel, fValor, BaseColor.WHITE, colorBorde);
                AgregarFilaComprobante(tablaDatos, "Estado del Expediente:", "Suscrito · En Revisión Final del Refugio", fLabel, fValor, colorFondoSuave, colorBorde);

                doc.Add(tablaDatos);

                // Compromisos aceptados
                Paragraph pCompTitulo = new Paragraph("COMPROMISOS LEGALMENTE ACEPTADOS POR EL ADOPTANTE", fSeccion);
                pCompTitulo.SpacingAfter = 10f;
                doc.Add(pCompTitulo);

                string[] clausulas = new string[]
                {
                    "1. Salud y Vacunación: Mantener al día su calendario de vacunas, desparasitación y atención veterinaria ante cualquier enfermedad.",
                    "2. Hogar Seguro y Nutrición: Garantizar un ambiente limpio, protegido del clima, alimentación balanceada diaria, agua fresca y trato digno sin maltrato.",
                    "3. No Abandono ni Venta: La mascota no podrá ser vendida, regalada ni abandonada. Ante cualquier dificultad grave, se notificará de inmediato a Dog Rescate.",
                    "4. Seguimiento de 30 Días: Subir fotografías y reportes de adaptación desde el panel de usuario durante los primeros 30 días posteriores a la adopción."
                };

                foreach (string c in clausulas)
                {
                    Paragraph pClausula = new Paragraph(c, fTexto);
                    pClausula.SpacingAfter = 7f;
                    pClausula.IndentationLeft = 8f;
                    doc.Add(pClausula);
                }

                PdfPTable tablaFirma = new PdfPTable(1);
                tablaFirma.WidthPercentage = 100f;
                tablaFirma.SpacingBefore = 24f;

                PdfPCell celdaFirma = new PdfPCell();
                celdaFirma.BackgroundColor = colorFondoSuave;
                celdaFirma.BorderColor = colorBorde;
                celdaFirma.Padding = 16f;
                celdaFirma.AddElement(new Paragraph("FIRMA DIGITAL REGISTRADA", fLabel));
                Paragraph pFirmante = new Paragraph(adoptante, fTitulo);
                pFirmante.SpacingBefore = 4f;
                pFirmante.SpacingAfter = 4f;
                celdaFirma.AddElement(pFirmante);
                celdaFirma.AddElement(new Paragraph("Documento generado electrónicamente el " + DateTime.Now.ToString("dd/MM/yyyy HH:mm") + " · Identidad facial verificada en Dog Rescate.", fSubtitulo));

                tablaFirma.AddCell(celdaFirma);
                doc.Add(tablaFirma);

                doc.Close();

                string nombreArchivo = "Comprobante_Adopcion_" + codigo.Replace("#", "").Trim() + ".pdf";
                Response.Clear();
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", "attachment; filename=\"" + nombreArchivo + "\"");
                Response.BinaryWrite(ms.ToArray());
                Response.Flush();
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }

        private void AgregarFilaComprobante(PdfPTable tabla, string etiqueta, string valor, Font fLabel, Font fValor, BaseColor fondo, BaseColor borde)
        {
            PdfPCell c1 = new PdfPCell(new Phrase(etiqueta, fLabel));
            c1.BackgroundColor = fondo;
            c1.BorderColor = borde;
            c1.Padding = 10f;

            PdfPCell c2 = new PdfPCell(new Phrase(valor, fValor));
            c2.BackgroundColor = fondo;
            c2.BorderColor = borde;
            c2.Padding = 10f;

            tabla.AddCell(c1);
            tabla.AddCell(c2);
        }
    }
}