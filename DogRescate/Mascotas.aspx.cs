using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DogRescate.claseLINQ;
namespace perros
{
   
    public partial class Mascotas : System.Web.UI.Page
    {

        MetodosLinq msc = new MetodosLinq();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarTarjetas();
            }
        }
        private void CargarTarjetas()
        {
            // Trae todas las mascotas desde MonsterASP y dibuja una tarjeta por cada fila
            rptMascotas.DataSource = msc.listaMascotas()
                                .Where(m => m.Estado != "Adoptado")
                                .ToList();
            rptMascotas.DataBind();
        }

        protected void rptMascotas_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }
        protected void btnVerInfo_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int id = Convert.ToInt32(btn.CommandArgument);

            var mascota = msc.BuscarMascota(id);

            if (mascota != null)
            {
                lblDescripcionModal.Text = string.IsNullOrEmpty(mascota.Descripcion)
                ? "Es un compañero cariñoso que busca un hogar lleno de amor."
                : mascota.Descripcion;
                lblTituloModal.Text = "Conoce a " + mascota.Nombre;
                imgFotoModal.ImageUrl = string.IsNullOrEmpty(mascota.Foto) ? "~/icon1.PNG" : mascota.Foto;
                lblEdadModal.Text = mascota.Edad + " años";
                lblTamanoModal.Text = mascota.Tamano;
                lblEstadoModal.Text = mascota.Estado;
                lblRazaModal.Text = mascota.Raza;
                lblEnergiaModal.Text = mascota.Energia;

                modalMascota.Show();
            }
        }
    }
}