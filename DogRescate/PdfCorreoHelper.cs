using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Web;

namespace DogRescate
{
    public class PdfCorreoHelper
    {
        public static string GenerarPdfHistorialMedico(HistorialMedico reg, Mascotas mascota, List<HistorialMedico> historialCompleto)
        {
            string carpeta = HttpContext.Current.Server.MapPath("~/pdfs/historial/");
            Directory.CreateDirectory(carpeta);

            string nombreArchivo = $"FichaMedica_M{mascota.ID}_{DateTime.Now:yyyyMMddHHmmss}.pdf";
            string rutaFisica = Path.Combine(carpeta, nombreArchivo);

            Document doc = new Document(PageSize.A4, 40, 40, 40, 40);
            PdfWriter.GetInstance(doc, new FileStream(rutaFisica, FileMode.Create));
            doc.Open();

            var fTitulo = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 16, new BaseColor(242, 101, 34));
            var fSub = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 11, BaseColor.DARK_GRAY);
            var fNormal = FontFactory.GetFont(FontFactory.HELVETICA, 10, BaseColor.BLACK);

            doc.Add(new Paragraph("DOG RESCATE - FICHA DE HISTORIAL MÉDICO", fTitulo));
            doc.Add(new Paragraph($"Mascota: {mascota.Nombre} (ID: #{mascota.ID} | Raza: {mascota.Raza})", fSub));
            doc.Add(new Paragraph($"Fecha de emisión: {DateTime.Now:dd/MM/yyyy HH:mm}\n\n", fNormal));

            doc.Add(new Paragraph("Última Atención Registrada:", fSub));
            doc.Add(new Paragraph($"• Tipo: {reg.TipoAtencion}", fNormal));
            doc.Add(new Paragraph($"• Descripción: {reg.Descripcion}", fNormal));
            doc.Add(new Paragraph($"• Estado de Salud: {reg.EstadoSalud}", fNormal));
            doc.Add(new Paragraph($"• Veterinario: {reg.Veterinario ?? "No especificado"}", fNormal));
            doc.Add(new Paragraph($"• Observaciones: {reg.Observaciones ?? "-"}\n\n", fNormal));

            PdfPTable tabla = new PdfPTable(4) { WidthPercentage = 100 };
            tabla.AddCell(new Phrase("Fecha", fSub));
            tabla.AddCell(new Phrase("Tipo", fSub));
            tabla.AddCell(new Phrase("Descripción", fSub));
            tabla.AddCell(new Phrase("Estado", fSub));

            foreach (var item in historialCompleto)
            {
                tabla.AddCell(new Phrase(item.FechaAtencion.ToString("dd/MM/yyyy"), fNormal));
                tabla.AddCell(new Phrase(item.TipoAtencion, fNormal));
                tabla.AddCell(new Phrase(item.Descripcion, fNormal));
                tabla.AddCell(new Phrase(item.EstadoSalud, fNormal));
            }

            doc.Add(tabla);
            doc.Close();

            return "~/pdfs/historial/" + nombreArchivo;
        }

        public static string GenerarPdfContratoAdopcion(Adopciones adopcion, SolicitudesAdopcion sol, List<HistorialMedico> historial)
        {
            string carpeta = HttpContext.Current.Server.MapPath("~/pdfs/adopciones/");
            Directory.CreateDirectory(carpeta);

            string nombreArchivo = $"ContratoAdopcion_{adopcion.CodigoAdopcion}.pdf";
            string rutaFisica = Path.Combine(carpeta, nombreArchivo);

            Document doc = new Document(PageSize.A4, 45, 45, 45, 45);
            PdfWriter.GetInstance(doc, new FileStream(rutaFisica, FileMode.Create));
            doc.Open();

            var fTitulo = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 16, new BaseColor(242, 101, 34));
            var fSub = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 11, BaseColor.BLACK);
            var fNormal = FontFactory.GetFont(FontFactory.HELVETICA, 10, BaseColor.BLACK);

            doc.Add(new Paragraph("ACTA Y CONTRATO DE ADOPCIÓN RESPONSABLE", fTitulo));
            doc.Add(new Paragraph($"Código de Adopción: {adopcion.CodigoAdopcion} | Solicitud: {sol.CodigoSolicitud}", fSub));
            doc.Add(new Paragraph($"Fecha de Adopción: {adopcion.FechaAdopcion:dd/MM/yyyy}\n\n", fNormal));

            doc.Add(new Paragraph("1. DATOS DEL ADOPTANTE", fSub));
            doc.Add(new Paragraph($"Nombre Completo: {sol.NombreAdoptante} | DNI: {sol.DniSolicitante}", fNormal));
            doc.Add(new Paragraph($"Correo: {sol.CorreoElectronico} | Teléfono: {sol.Telefono}", fNormal));
            doc.Add(new Paragraph($"Vivienda: {sol.TipoVivienda} | Horas solo al día: {sol.HorasSolo}\n\n", fNormal));

            doc.Add(new Paragraph("2. DATOS DE LA MASCOTA Y ESTADO MÉDICO DE ENTREGA", fSub));
            doc.Add(new Paragraph($"Mascota: {sol.NombreMascota} (Código: {sol.CodigoMascota})", fNormal));
            string ultimoEstado = historial.Count > 0 ? $"{historial[0].EstadoSalud} ({historial[0].Descripcion})" : "Sin observaciones médicas previas";
            doc.Add(new Paragraph($"Último reporte veterinario: {ultimoEstado}\n\n", fNormal));

            doc.Add(new Paragraph("3. COMPROMISO DE SEGUIMIENTO POST-ADOPCIÓN (30 DÍAS)", fSub));
            doc.Add(new Paragraph(
                $"El adoptante asume el compromiso formal de velar por la salud, alimentación y bienestar de {sol.NombreMascota}, " +
                $"y acepta enviar evidencia fotográfica y testimonio actual del estado de la mascota a través de la plataforma Dog Rescate " +
                $"durante un período de treinta (30) días calendario posteriores a la adopción (hasta el {adopcion.FechaFinSeguimiento:dd/MM/yyyy}).\n\n", fNormal));

            doc.Add(new Paragraph("____________________________________          ____________________________________", fNormal));
            doc.Add(new Paragraph("         Firma del Adoptante                                     Administración Dog Rescate", fNormal));

            doc.Close();
            return "~/pdfs/adopciones/" + nombreArchivo;
        }

        public static void EnviarCorreoConPdf(string destinatario, string asunto, string cuerpoHtml, string rutaVirtualPdf)
        {
            if (string.IsNullOrWhiteSpace(destinatario)) return;

            string host = ConfigurationManager.AppSettings["SmtpHost"];
            int port = int.Parse(ConfigurationManager.AppSettings["SmtpPort"]);
            string user = ConfigurationManager.AppSettings["SmtpUser"];
            string pass = ConfigurationManager.AppSettings["SmtpPass"];

            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(user, "Dog Rescate");
                mail.To.Add(destinatario);
                mail.Subject = asunto;
                mail.Body = cuerpoHtml;
                mail.IsBodyHtml = true;

                if (!string.IsNullOrEmpty(rutaVirtualPdf))
                {
                    string rutaFisica = HttpContext.Current.Server.MapPath(rutaVirtualPdf);
                    if (File.Exists(rutaFisica))
                    {
                        mail.Attachments.Add(new Attachment(rutaFisica));
                    }
                }

                using (SmtpClient smtp = new SmtpClient(host, port))
                {
                    smtp.Credentials = new NetworkCredential(user, pass);
                    smtp.EnableSsl = true;
                    smtp.Send(mail);
                }
            }
        }
    }
}