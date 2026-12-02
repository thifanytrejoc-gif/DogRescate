using System;
using System.Collections.Generic;
using System.Linq;

namespace DogRescate
{
    public class usuarioDAO
    {
        private DataClasses1DataContext content = new DataClasses1DataContext();

        public string UltimoError { get; private set; }

        public List<Usuarios> ListaUsuarios()
        {
            var consulta = from u in content.Usuarios
                           select u;
            return consulta.ToList();
        }

        public void InsertarUsuario(string nombre, string dni, string user, string pass, string fotoRuta, string vectorFacial)
        {
            Usuarios u = new Usuarios();
            u.NombreCompleto = nombre != null ? nombre.Trim() : string.Empty;
            u.Dni = dni != null ? dni.Trim() : string.Empty;
            u.Usuario = user != null ? user.Trim() : string.Empty;
            u.Contrasena = pass;
            u.FotoRuta = fotoRuta;
            u.VectorFacial = vectorFacial;
            u.Rol = "USUARIO";
            u.FechaRegistro = DateTime.Now;

            content.Usuarios.InsertOnSubmit(u);
            content.SubmitChanges();
        }

        public bool GuardarBiometriaUsuario(int idUsuario, string fotoRuta, string vectorJson)
        {
            var usuario = content.Usuarios.FirstOrDefault(u => u.Id == idUsuario);
            if (usuario != null)
            {
                usuario.FotoRuta = fotoRuta;
                usuario.VectorFacial = vectorJson;
                content.SubmitChanges();
                return true;
            }
            return false;
        }

        public bool GuardarVectorUsuario(string usuario, string vectorJson)
        {
            string limpio = usuario != null ? usuario.Replace("@", "").Trim() : string.Empty;
            var u = content.Usuarios.FirstOrDefault(x => x.Usuario == limpio);
            if (u == null) return false;
            u.VectorFacial = vectorJson;
            content.SubmitChanges();
            return true;
        }

        public List<Usuarios> ObtenerUsuariosConBiometria()
        {
            return content.Usuarios
                          .Where(u => u.VectorFacial != null && u.VectorFacial != "")
                          .ToList();
        }

        public bool ExisteUsuarioODni(string user, string dni)
        {
            string usuarioLimpio = user != null ? user.Trim() : string.Empty;
            string dniLimpio = dni != null ? dni.Trim() : string.Empty;

            return content.Usuarios.Any(u => u.Usuario == usuarioLimpio || u.Dni == dniLimpio);
        }

        public Usuarios ValidarLogin(string user, string pass)
        {
            string usuarioLimpio = user != null ? user.Trim() : string.Empty;
            return content.Usuarios.FirstOrDefault(u => u.Usuario == usuarioLimpio && u.Contrasena == pass);
        }

        public bool ActualizarRol(string dni, string nuevoRol)
        {
            var usuario = content.Usuarios.FirstOrDefault(u => u.Dni == dni);
            if (usuario != null)
            {
                usuario.Rol = nuevoRol.ToUpper();
                content.SubmitChanges();
                return true;
            }
            return false;
        }

        public bool EliminarUsuario(string dni)
        {
            var usuario = content.Usuarios.FirstOrDefault(u => u.Dni == dni);
            if (usuario != null)
            {
                content.Usuarios.DeleteOnSubmit(usuario);
                content.SubmitChanges();
                return true;
            }
            return false;
        }

        public string RegistrarSolicitud(SolicitudesAdopcion nueva)
        {
            try
            {
                content.SolicitudesAdopcion.InsertOnSubmit(nueva);
                content.SubmitChanges();
                return "OK";
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public List<SolicitudesAdopcion> ListarSolicitudes()
        {
            return content.SolicitudesAdopcion
                          .OrderByDescending(s => s.FechaSolicitud)
                          .ToList();
        }

        public SolicitudesAdopcion ObtenerUltimaSolicitudUsuario(string usuarioAdoptante)
        {
            if (string.IsNullOrWhiteSpace(usuarioAdoptante)) return null;
            string limpio = usuarioAdoptante.Replace("@", "").Trim();
            string conArroba = "@" + limpio;

            return content.SolicitudesAdopcion
                          .Where(s => s.UsuarioAdoptante == limpio
                                   || s.UsuarioAdoptante == conArroba
                                   || s.NombreAdoptante == limpio)
                          .OrderByDescending(s => s.Id)
                          .FirstOrDefault();
        }

        public bool ConfirmarIdentidadSolicitud(string usuarioAdoptante)
        {
            try
            {
                var sol = ObtenerUltimaSolicitudUsuario(usuarioAdoptante);
                if (sol == null)
                {
                    UltimoError = "No se encontró solicitud activa para: " + usuarioAdoptante;
                    return false;
                }

                string nuevoEstado = (sol.ContratoFirmado == true) ? "Aprobado" : "Verificado";
                string nuevaObs = (sol.ContratoFirmado == true) ? "—" : "Falta firmar contrato";

                int filas = content.ExecuteCommand(
                    "UPDATE SolicitudesAdopcion SET IdentidadVerificada = 1, Estado = {0}, ObservacionAccion = {1} WHERE Id = {2}",
                    nuevoEstado, nuevaObs, sol.Id
                );

                return filas > 0;
            }
            catch (Exception ex)
            {
                UltimoError = ex.Message;
                return false;
            }
        }

        public bool ActualizarEstadoSolicitud(int idSolicitud, string nuevoEstado)
        {
            try
            {
                var sol = content.SolicitudesAdopcion.FirstOrDefault(s => s.Id == idSolicitud);
                if (sol != null)
                {
                    sol.Estado = nuevoEstado;

                    if (nuevoEstado == "Aprobado")
                    {
                        sol.IdentidadVerificada = true;
                        sol.ContratoFirmado = true;
                        sol.ObservacionAccion = "—";
                    }
                    else if (nuevoEstado == "Verificado")
                    {
                        sol.IdentidadVerificada = true;
                        sol.ContratoFirmado = false;
                        sol.ObservacionAccion = "Falta firmar contrato";
                    }
                    else
                    {
                        sol.IdentidadVerificada = false;
                        sol.ContratoFirmado = false;
                        sol.ObservacionAccion = "—";
                    }

                    content.SubmitChanges();
                    return true;
                }
                return false;
            }
            catch (Exception)
            {
                return false;
            }
        }

        public bool EliminarSolicitud(int idSolicitud)
        {
            try
            {
                var sol = content.SolicitudesAdopcion.FirstOrDefault(s => s.Id == idSolicitud);
                if (sol != null)
                {
                    content.SolicitudesAdopcion.DeleteOnSubmit(sol);
                    content.SubmitChanges();
                    return true;
                }
                return false;
            }
            catch (Exception)
            {
                return false;
            }
        }
    }
}