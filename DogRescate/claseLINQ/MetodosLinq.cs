using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DogRescate.claseLINQ
{
    public class MetodosLinq
    {
        DataClasses1DataContext dtc = new DataClasses1DataContext();

        public List<Mascotas> listaMascotas()
        {
            var consulta = from m in dtc.Mascotas
                           select m;
            return consulta.ToList();
        }

        // 2. INSERTAR NUEVA MASCOTA
        public void insertarMascota(string foto, string nombre, string raza, int edad, string tamano, string energia, string estado, string descripcion)
        {
            Mascotas m = new Mascotas();
            m.Foto = foto;
            m.Nombre = nombre;
            m.Raza = raza;
            m.Edad = edad;
            m.Tamano = tamano;
            m.Energia = energia;
            m.Estado = estado;
            m.Descripcion = descripcion;

            dtc.Mascotas.InsertOnSubmit(m);
            dtc.SubmitChanges();
        }

        // 3. BUSCAR MASCOTA POR ID
        public Mascotas BuscarMascota(int id)
        {
            var p = from m in dtc.Mascotas
                    where m.ID == id
                    select m;

            if (p.Count() > 0)
            {
                return p.First();
            }
            else
            {
                return null;
            }
        }

        // 4. ACTUALIZAR MASCOTA (Incluye cambio de Estado)
        public void ActualizarMascota(int id, string foto, string nombre, string raza, int edad, string tamano, string energia, string estado, string descripcion)
        {
            var masc = (from m in dtc.Mascotas
                        where m.ID == id
                        select m).First();

            masc.Foto = foto;
            masc.Nombre = nombre;
            masc.Raza = raza;
            masc.Edad = edad;
            masc.Tamano = tamano;
            masc.Energia = energia;
            masc.Estado = estado;
            masc.Descripcion = descripcion;

            dtc.SubmitChanges();
        }

        // 5. ELIMINAR MASCOTA
        public void EliminarMascota(int id)
        {
            var masc = (from m in dtc.Mascotas
                        where m.ID == id
                        select m).First();

            dtc.Mascotas.DeleteOnSubmit(masc);
            dtc.SubmitChanges();
        }
    }
}