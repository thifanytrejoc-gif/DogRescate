using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using DogRescate.claseLINQ;
using System.IO;
using iTextSharp.text;
using iTextSharp.text.pdf;


namespace Proyecto
{
    public partial class registrarMascota : System.Web.UI.Page
    {

        MetodosLinq msc = new MetodosLinq();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarTabla();

                int reporteId;

                if (int.TryParse(Request.QueryString["reporteId"], out reporteId))
                {
                    CargarDatosReporte(reporteId);
                }
            }
        }

        private void CargarDatosReporte(int reporteId)
        {
            using (DogRescate.DataClasses1DataContext db =
                new DogRescate.DataClasses1DataContext())
            {
                var reporte = db.SolicitudesRescate
                    .FirstOrDefault(r => r.Id == reporteId
                                      && r.Estado == "Aprobado");

                if (reporte == null)
                {
                    ClientScript.RegisterStartupScript(
                        GetType(),
                        "aviso",
                        "alert('No se encontró un reporte aprobado.');",
                        true);
                    return;
                }

                txtRaza.Text = reporte.Raza ?? "";

                string edadTexto = reporte.EdadAproximada ?? "";
                string numeros = new string(
                    edadTexto.TakeWhile(char.IsDigit).ToArray());

                txtEdad.Text = numeros;

                if (ddlTamaño.Items.FindByValue(reporte.Tamano ?? "") != null)
                {
                    ddlTamaño.SelectedValue = reporte.Tamano;
                }

                txtURL.Text = string.IsNullOrWhiteSpace(reporte.Foto)
                    ? ""
                    : "~/" + reporte.Foto.Trim();

                txtDescripcion.Text = "";
            }
        }

        void CargarTabla()
        {
            grvMascotas.DataSource = msc.listaMascotas();
            grvMascotas.DataBind();
        }


        protected void btnInsertar_Click(object sender, EventArgs e)
        {
            int edad;

            if (!int.TryParse(txtEdad.Text, out edad) || edad < 0 || edad > 20)
            {
                MostrarAvisoMascota("Ingresa una edad válida entre 0 y 20 años.");
                return;
            }

            int reporteId;
            bool vieneDeReporte = int.TryParse(
                Request.QueryString["reporteId"], out reporteId);

            if (vieneDeReporte)
            {
                using (DogRescate.DataClasses1DataContext db =
                    new DogRescate.DataClasses1DataContext())
                {
                    var reporte = db.SolicitudesRescate
                        .FirstOrDefault(r => r.Id == reporteId);

                    if (reporte == null || reporte.Estado != "Aprobado")
                    {
                        MostrarAvisoMascota(
                            "Este reporte no está aprobado o ya fue registrado.");
                        return;
                    }

                    msc.insertarMascota(
                        txtURL.Text,
                        txtNombre.Text,
                        txtRaza.Text,
                        edad,
                        ddlTamaño.SelectedValue,
                        ddlNivel.SelectedValue,
                        ddlEstado.SelectedValue,
                        txtDescripcion.Text);

                    reporte.Estado = "Registrado";
                    db.SubmitChanges();
                }

                Response.Redirect("~/gestionarRescates.aspx");
                return;
            }

            msc.insertarMascota(
                txtURL.Text,
                txtNombre.Text,
                txtRaza.Text,
                edad,
                ddlTamaño.SelectedValue,
                ddlNivel.SelectedValue,
                ddlEstado.SelectedValue,
                txtDescripcion.Text);

            CargarTabla();
            MostrarAvisoMascota("Mascota registrada correctamente.");
        }

        private void MostrarAvisoMascota(string mensaje)
        {
            string texto = mensaje.Replace("\\", "\\\\")
                                  .Replace("'", "\\'")
                                  .Replace("\r", " ")
                                  .Replace("\n", " ");

            ClientScript.RegisterStartupScript(
                GetType(),
                "avisoMascota",
                "alert('" + texto + "');",
                true);
        }


        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            if (txtID.Text == "" || txtEdad.Text == "")
            {
                
                return;
            }

            int id = Convert.ToInt32(txtID.Text);
            int edad = Convert.ToInt32(txtEdad.Text);
            msc.ActualizarMascota(  
                id,
                txtURL.Text,
                txtNombre.Text,
                txtRaza.Text,
                edad,
                ddlTamaño.SelectedValue,
                ddlNivel.SelectedValue,
                ddlEstado.SelectedValue,
                txtDescripcion.Text
                );

            CargarTabla();
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            int c;
            c = Convert.ToInt32(txtBusqueda.Text);

            if (msc.BuscarMascota(c) == null)
            {
                txtID.Text = "";
                txtURL.Text = "";
                txtNombre.Text = "";
                txtRaza.Text = "";
                txtEdad.Text = "";
                txtDescripcion.Text = "";
                
            }
            else
            {
                txtURL.Text = msc.BuscarMascota(c).Foto.ToString();
                txtNombre.Text = msc.BuscarMascota(c).Nombre.ToString();
                txtRaza.Text = msc.BuscarMascota(c).Raza.ToString();
                txtEdad.Text = msc.BuscarMascota(c).Edad.ToString();
                ddlTamaño.SelectedValue = msc.BuscarMascota(c).Tamano.ToString();
                ddlNivel.SelectedValue = msc.BuscarMascota(c).Energia.ToString();
                ddlEstado.SelectedValue = msc.BuscarMascota(c).Estado.ToString();
                txtDescripcion.Text = msc.BuscarMascota(c).Descripcion ?? "";
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            int id = int.Parse(txtID.Text);
            msc.EliminarMascota(id);
            CargarTabla();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            txtURL.Text = "";
            txtID.Text = "";
            txtNombre.Text = "";
            txtDescripcion.Text = "";
            txtEdad.Text = "";
            txtRaza.Text = "";
            ddlEstado.SelectedValue = "";
            ddlNivel.SelectedValue = "";
            ddlTamaño.SelectedValue = "";
        }

        protected void btnAnterior_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/formAdmin.aspx");
        }

        protected void btnGenerarPDF_Click(object sender, EventArgs e)
        {
            var lista = msc.listaMascotas();

            Document doc = new Document(PageSize.A4.Rotate(), 25f, 25f, 30f, 30f);
            MemoryStream ms = new MemoryStream();
            PdfWriter.GetInstance(doc, ms);

            doc.Open();

            // Colores DogRescate
            BaseColor colorNaranja = new BaseColor(232, 121, 40);
            BaseColor colorOscuro = new BaseColor(25, 22, 19);
            BaseColor colorFilaAlterna = new BaseColor(248, 245, 242);
            BaseColor colorBorde = new BaseColor(210, 203, 197);

            // Fuentes 
            iTextSharp.text.Font fTitulo = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 18, colorOscuro);
            iTextSharp.text.Font fSubtitulo = FontFactory.GetFont(FontFactory.HELVETICA, 10, BaseColor.GRAY);
            iTextSharp.text.Font fEncabezado = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 10, BaseColor.WHITE);
            iTextSharp.text.Font fCelda = FontFactory.GetFont(FontFactory.HELVETICA, 9, BaseColor.BLACK);
            iTextSharp.text.Font fCeldaNegrita = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 9, colorOscuro);

            // Título y fecha
            Paragraph titulo = new Paragraph("REPORTE DE MASCOTAS REGISTRADAS - DOGRESCATE", fTitulo);
            doc.Add(titulo);

            Paragraph subtitulo = new Paragraph($"Fecha: {DateTime.Now:dd/MM/yyyy HH:mm}   |   Total de registros: {lista.Count}\n\n", fSubtitulo);
            doc.Add(subtitulo);

            // Tabla de 8 columnas
            PdfPTable tabla = new PdfPTable(8);
            tabla.WidthPercentage = 100;
            tabla.SetWidths(new float[] { 6f, 13f, 13f, 9f, 11f, 10f, 12f, 26f });

            string[] headers = { "ID", "Nombre", "Raza", "Edad", "Tamaño", "Energía", "Estado", "Descripción" };

            foreach (string h in headers)
            {
                PdfPCell cell = new PdfPCell(new Phrase(h, fEncabezado));
                cell.BackgroundColor = colorNaranja;
                cell.HorizontalAlignment = Element.ALIGN_CENTER;
                cell.VerticalAlignment = Element.ALIGN_MIDDLE;
                cell.Padding = 7f;
                cell.BorderColor = colorNaranja;
                tabla.AddCell(cell);
            }

            bool alternar = false;
            foreach (var m in lista)
            {
                BaseColor bg = alternar ? colorFilaAlterna : BaseColor.WHITE;
                alternar = !alternar;

                string[] valores = {
            m.ID.ToString(),
            m.Nombre,
            m.Raza,
            m.Edad + " años",
            m.Tamano,
            m.Energia,
            m.Estado,
            string.IsNullOrEmpty(m.Descripcion) ? "Sin descripción" : m.Descripcion
        };

                for (int i = 0; i < valores.Length; i++)
                {
                    PdfPCell cell = new PdfPCell(new Phrase(valores[i], i == 1 ? fCeldaNegrita : fCelda));
                    cell.BackgroundColor = bg;
                    cell.BorderColor = colorBorde;
                    cell.Padding = 6f;
                    cell.VerticalAlignment = Element.ALIGN_MIDDLE;
                    cell.HorizontalAlignment = (i == 0 || i == 3 || i == 4 || i == 5 || i == 6) ? Element.ALIGN_CENTER : Element.ALIGN_LEFT;
                    tabla.AddCell(cell);
                }
            }

            doc.Add(tabla);
            doc.Close();

            // Descargar el PDF
            byte[] bytes = ms.ToArray();
            Response.Clear();
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-disposition", "attachment;filename=Reporte_Mascotas_DogRescate.pdf");
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.BinaryWrite(bytes);
            Response.End();
        }
    }

}