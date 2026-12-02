using System;
using System.Collections.Generic;
using System.Linq;

namespace DogRescate
{
    public class adopcionMedicoDAO
    {
        // ==================== MÓDULO 5: HISTORIAL MÉDICO ====================

        public List<Mascotas> ListarMascotas()
        {
            using (var db = new DataClasses1DataContext())
            {
                return db.Mascotas.OrderBy(m => m.Nombre).ToList();
            }
        }

        public Mascotas ObtenerMascotaPorId(int id)
        {
            using (var db = new DataClasses1DataContext())
            {
                return db.Mascotas.FirstOrDefault(m => m.ID == id);
            }
        }

        public List<dynamic> ListarHistorial(string filtro = "")
        {
            using (var db = new DataClasses1DataContext())
            {
                var query = from h in db.HistorialMedico
                            join m in db.Mascotas on h.MascotaId equals m.ID
                            select new
                            {
                                h.Id,
                                h.MascotaId,
                                NombreMascota = m.Nombre,
                                m.Raza,
                                h.TipoAtencion,
                                h.Descripcion,
                                h.Veterinario,
                                h.EstadoSalud,
                                h.FechaAtencion,
                                h.ProximaCita,
                                h.Observaciones
                            };

                if (!string.IsNullOrWhiteSpace(filtro))
                {
                    query = query.Where(x => x.NombreMascota.Contains(filtro) ||
                                             x.TipoAtencion.Contains(filtro) ||
                                             x.EstadoSalud.Contains(filtro));
                }

                return query.OrderByDescending(x => x.FechaAtencion).ToList<dynamic>();
            }
        }

        public List<HistorialMedico> ListarHistorialPorMascota(int mascotaId)
        {
            using (var db = new DataClasses1DataContext())
            {
                return db.HistorialMedico
                         .Where(h => h.MascotaId == mascotaId)
                         .OrderByDescending(h => h.FechaAtencion)
                         .ToList();
            }
        }

        public HistorialMedico ObtenerHistorialPorId(int id)
        {
            using (var db = new DataClasses1DataContext())
            {
                return db.HistorialMedico.FirstOrDefault(h => h.Id == id);
            }
        }

        public bool InsertarHistorial(HistorialMedico nuevo, out string rutaPdf)
        {
            rutaPdf = null;
            using (var db = new DataClasses1DataContext())
            {
                var mascota = db.Mascotas.FirstOrDefault(m => m.ID == nuevo.MascotaId);
                if (mascota == null) return false;

                nuevo.FechaAtencion = DateTime.Now;
                db.HistorialMedico.InsertOnSubmit(nuevo);
                db.SubmitChanges();

                var historialMascota = db.HistorialMedico
                    .Where(h => h.MascotaId == nuevo.MascotaId)
                    .OrderByDescending(h => h.FechaAtencion).ToList();

                rutaPdf = PdfCorreoHelper.GenerarPdfHistorialMedico(nuevo, mascota, historialMascota);
                NotificarAdoptanteSiExiste(db, nuevo, mascota, rutaPdf);
                return true;
            }
        }

        public bool ActualizarHistorial(HistorialMedico editado, out string rutaPdf)
        {
            rutaPdf = null;
            using (var db = new DataClasses1DataContext())
            {
                var actual = db.HistorialMedico.FirstOrDefault(h => h.Id == editado.Id);
                var mascota = db.Mascotas.FirstOrDefault(m => m.ID == editado.MascotaId);
                if (actual == null || mascota == null) return false;

                actual.MascotaId = editado.MascotaId;
                actual.TipoAtencion = editado.TipoAtencion;
                actual.Descripcion = editado.Descripcion;
                actual.Veterinario = editado.Veterinario;
                actual.EstadoSalud = editado.EstadoSalud;
                actual.ProximaCita = editado.ProximaCita;
                actual.Observaciones = editado.Observaciones;
                db.SubmitChanges();

                var historialMascota = db.HistorialMedico
                    .Where(h => h.MascotaId == actual.MascotaId)
                    .OrderByDescending(h => h.FechaAtencion).ToList();

                rutaPdf = PdfCorreoHelper.GenerarPdfHistorialMedico(actual, mascota, historialMascota);
                NotificarAdoptanteSiExiste(db, actual, mascota, rutaPdf);
                return true;
            }
        }

        public bool EliminarHistorial(int id)
        {
            using (var db = new DataClasses1DataContext())
            {
                var reg = db.HistorialMedico.FirstOrDefault(h => h.Id == id);
                if (reg == null) return false;
                db.HistorialMedico.DeleteOnSubmit(reg);
                db.SubmitChanges();
                return true;
            }
        }

        private void NotificarAdoptanteSiExiste(DataClasses1DataContext db, HistorialMedico reg, Mascotas mascota, string rutaPdf)
        {
            var adop = db.Adopciones.FirstOrDefault(a => a.MascotaId == mascota.ID);
            SolicitudesAdopcion sol = null;

            if (adop != null)
                sol = db.SolicitudesAdopcion.FirstOrDefault(s => s.Id == adop.SolicitudId);
            else
                sol = db.SolicitudesAdopcion
                        .Where(s => (s.CodigoMascota == mascota.ID.ToString() || s.NombreMascota == mascota.Nombre) && s.Estado == "Aprobado")
                        .OrderByDescending(s => s.Id).FirstOrDefault();

            if (sol != null && !string.IsNullOrEmpty(sol.CorreoElectronico))
            {
                try
                {
                    string cuerpo = $"<p>Hola <b>{sol.NombreAdoptante}</b>,</p>" +
                                    $"<p>Se ha registrado una actualización en el historial médico de <b>{mascota.Nombre}</b> " +
                                    $"({reg.TipoAtencion}: {reg.Descripcion}).</p>" +
                                    $"<p>Adjuntamos la ficha médica actualizada en PDF.</p>";
                    PdfCorreoHelper.EnviarCorreoConPdf(sol.CorreoElectronico,
                        $"Actualización Médica de {mascota.Nombre} - Dog Rescate", cuerpo, rutaPdf);
                }
                catch { }
            }
        }

        // ==================== MÓDULO 6: ADOPCIONES Y SEGUIMIENTO 30 DÍAS ====================

        public List<dynamic> ListarSolicitudesDisponibles()
        {
            using (var db = new DataClasses1DataContext())
            {
                var idsYaAdoptados = db.Adopciones.Select(a => a.SolicitudId).ToList();

                return db.SolicitudesAdopcion
                         .Where(s => !idsYaAdoptados.Contains(s.Id))
                         .OrderByDescending(s => s.Id)
                         .Select(s => new
                         {
                             s.Id,
                             DescripcionCombo = s.CodigoSolicitud + " - " + s.NombreAdoptante + " (" + s.NombreMascota + ")"
                         })
                         .ToList<dynamic>();
            }
        }

        public bool RegistrarAdopcionManual(int solicitudId, int mascotaId, out string rutaPdf)
        {
            rutaPdf = null;
            using (var db = new DataClasses1DataContext())
            {
                var sol = db.SolicitudesAdopcion.FirstOrDefault(s => s.Id == solicitudId);
                var perro = db.Mascotas.FirstOrDefault(m => m.ID == mascotaId);
                if (sol == null || perro == null) return false;

                if (db.Adopciones.Any(a => a.SolicitudId == solicitudId)) return false;

                sol.Estado = "Aprobado";
                perro.Estado = "Adoptado";

                int correlativo = db.Adopciones.Count() + 1;
                DateTime hoy = DateTime.Now;

                Adopciones nueva = new Adopciones
                {
                    SolicitudId = sol.Id,
                    MascotaId = perro.ID,
                    CodigoAdopcion = $"ADP-{correlativo:D4}",
                    FechaAdopcion = hoy,
                    FechaFinSeguimiento = hoy.AddDays(30),
                    CompromisoAceptado = true,
                    EstadoSeguimiento = "Activo"
                };

                var historial = db.HistorialMedico
                    .Where(h => h.MascotaId == perro.ID)
                    .OrderByDescending(h => h.FechaAtencion).ToList();

                rutaPdf = PdfCorreoHelper.GenerarPdfContratoAdopcion(nueva, sol, historial);
                nueva.PdfConstanciaRuta = rutaPdf;

                db.Adopciones.InsertOnSubmit(nueva);
                db.SubmitChanges();

                try
                {
                    string cuerpo = $"<h3>¡Felicidades {sol.NombreAdoptante}!</h3>" +
                                    $"<p>Tu adopción de <b>{perro.Nombre}</b> ha sido registrada bajo el código <b>{nueva.CodigoAdopcion}</b>.</p>" +
                                    $"<p>Adjuntamos tu Contrato de Adopción. Recuerda enviar tus reportes de seguimiento durante los próximos 30 días.</p>";
                    PdfCorreoHelper.EnviarCorreoConPdf(sol.CorreoElectronico,
                        $"Contrato de Adopción {nueva.CodigoAdopcion} - Dog Rescate", cuerpo, rutaPdf);
                }
                catch { }

                return true;
            }
        }

        public bool ConcretarAdopcionDesdeSolicitud(int solicitudId)
        {
            using (var db = new DataClasses1DataContext())
            {
                var sol = db.SolicitudesAdopcion.FirstOrDefault(s => s.Id == solicitudId);
                if (sol == null) return false;

                var existente = db.Adopciones.FirstOrDefault(a => a.SolicitudId == solicitudId);
                if (existente != null) return true;

                // Buscar el perro en Mascotas y marcarlo como Adoptado
                Mascotas perro = null;
                if (int.TryParse(sol.CodigoMascota, out int idParsed))
                    perro = db.Mascotas.FirstOrDefault(m => m.ID == idParsed);
                if (perro == null)
                    perro = db.Mascotas.FirstOrDefault(m => m.Nombre == sol.NombreMascota);

                int? mascotaId = null;
                if (perro != null)
                {
                    mascotaId = perro.ID;
                    perro.Estado = "Adoptado";
                }

                int correlativo = db.Adopciones.Count() + 1;
                DateTime hoy = DateTime.Now;

                Adopciones nueva = new Adopciones
                {
                    SolicitudId = sol.Id,
                    MascotaId = mascotaId,
                    CodigoAdopcion = $"ADP-{correlativo:D4}",
                    FechaAdopcion = hoy,
                    FechaFinSeguimiento = hoy.AddDays(30),
                    CompromisoAceptado = true,
                    EstadoSeguimiento = "Activo"
                };

                var historial = mascotaId.HasValue
                    ? db.HistorialMedico.Where(h => h.MascotaId == mascotaId.Value).OrderByDescending(h => h.FechaAtencion).ToList()
                    : new List<HistorialMedico>();

                string rutaPdf = PdfCorreoHelper.GenerarPdfContratoAdopcion(nueva, sol, historial);
                nueva.PdfConstanciaRuta = rutaPdf;

                db.Adopciones.InsertOnSubmit(nueva);
                db.SubmitChanges();

                try
                {
                    string cuerpo = $"<h3>¡Felicidades {sol.NombreAdoptante}!</h3>" +
                                    $"<p>Tu solicitud para adoptar a <b>{sol.NombreMascota}</b> ha sido <b>APROBADA</b>.</p>" +
                                    $"<p>Adjuntamos tu Contrato de Adopción (<b>{nueva.CodigoAdopcion}</b>). " +
                                    $"Recuerda que durante los próximos <b>30 días</b> (hasta el {nueva.FechaFinSeguimiento:dd/MM/yyyy}) " +
                                    $"deberás ingresar a tu panel de usuario para subir fotos y testimonios del estado de salud de tu mascota.</p>";

                    PdfCorreoHelper.EnviarCorreoConPdf(sol.CorreoElectronico,
                        $"Contrato de Adopción {nueva.CodigoAdopcion} - Dog Rescate", cuerpo, rutaPdf);
                }
                catch { }

                return true;
            }
        }

        public List<dynamic> ListarAdopcionesCompletas(string filtro = "")
        {
            using (var db = new DataClasses1DataContext())
            {
                var query = from a in db.Adopciones
                            join s in db.SolicitudesAdopcion on a.SolicitudId equals s.Id
                            select new
                            {
                                a.Id,
                                a.CodigoAdopcion,
                                a.FechaAdopcion,
                                a.FechaFinSeguimiento,
                                a.EstadoSeguimiento,
                                a.PdfConstanciaRuta,
                                s.NombreAdoptante,
                                s.UsuarioAdoptante,
                                s.DniSolicitante,
                                s.CorreoElectronico,
                                s.Telefono,
                                s.CodigoMascota,
                                s.NombreMascota,
                                TotalReportes = db.SeguimientosAdopcion.Count(seg => seg.AdopcionId == a.Id),
                                PendientesRevision = db.SeguimientosAdopcion.Count(seg => seg.AdopcionId == a.Id && seg.EstadoRevision == "Pendiente")
                            };

                if (!string.IsNullOrWhiteSpace(filtro))
                {
                    query = query.Where(x => x.CodigoAdopcion.Contains(filtro) ||
                                             x.NombreAdoptante.Contains(filtro) ||
                                             x.DniSolicitante.Contains(filtro) ||
                                             x.NombreMascota.Contains(filtro));
                }

                return query.OrderByDescending(x => x.FechaAdopcion).ToList<dynamic>();
            }
        }

        public bool ActualizarEstadoAdopcion(int adopcionId, string nuevoEstado)
        {
            using (var db = new DataClasses1DataContext())
            {
                var adop = db.Adopciones.FirstOrDefault(a => a.Id == adopcionId);
                if (adop == null) return false;
                adop.EstadoSeguimiento = nuevoEstado;
                db.SubmitChanges();
                return true;
            }
        }

        public bool EliminarAdopcion(int adopcionId)
        {
            using (var db = new DataClasses1DataContext())
            {
                var segs = db.SeguimientosAdopcion.Where(s => s.AdopcionId == adopcionId);
                db.SeguimientosAdopcion.DeleteAllOnSubmit(segs);

                var adop = db.Adopciones.FirstOrDefault(a => a.Id == adopcionId);
                if (adop == null) return false;

                if (adop.MascotaId.HasValue)
                {
                    var perro = db.Mascotas.FirstOrDefault(m => m.ID == adop.MascotaId.Value);
                    if (perro != null) perro.Estado = "Disponible";
                }

                db.Adopciones.DeleteOnSubmit(adop);
                db.SubmitChanges();
                return true;
            }
        }

        // ==================== SEGUIMIENTO POST-ADOPCIÓN (USUARIO Y ADMIN) ====================

        public dynamic ObtenerAdopcionActivaUsuario(string usuarioAdoptante)
        {
            using (var db = new DataClasses1DataContext())
            {
                DateTime ahora = DateTime.Now;
                return (from a in db.Adopciones
                        join s in db.SolicitudesAdopcion on a.SolicitudId equals s.Id
                        where s.UsuarioAdoptante == usuarioAdoptante
                              && a.EstadoSeguimiento == "Activo"
                              && ahora <= a.FechaFinSeguimiento
                        orderby a.FechaAdopcion descending
                        select new
                        {
                            a.Id,
                            a.CodigoAdopcion,
                            a.FechaAdopcion,
                            a.FechaFinSeguimiento,
                            a.PdfConstanciaRuta,
                            s.NombreAdoptante,
                            s.NombreMascota,
                            s.CodigoMascota
                        }).FirstOrDefault();
            }
        }

        public bool RegistrarSeguimientoUsuario(int adopcionId, string testimonio, string fotoRuta)
        {
            using (var db = new DataClasses1DataContext())
            {
                SeguimientosAdopcion seg = new SeguimientosAdopcion
                {
                    AdopcionId = adopcionId,
                    FechaEnvio = DateTime.Now,
                    Testimonio = testimonio,
                    FotoRuta = fotoRuta,
                    EstadoRevision = "Pendiente"
                };
                db.SeguimientosAdopcion.InsertOnSubmit(seg);
                db.SubmitChanges();
                return true;
            }
        }

        public List<SeguimientosAdopcion> ListarSeguimientosPorAdopcion(int adopcionId)
        {
            using (var db = new DataClasses1DataContext())
            {
                return db.SeguimientosAdopcion
                         .Where(s => s.AdopcionId == adopcionId)
                         .OrderByDescending(s => s.FechaEnvio)
                         .ToList();
            }
        }

        public bool MarcarSeguimientoRevisado(int seguimientoId, string comentarioAdmin)
        {
            using (var db = new DataClasses1DataContext())
            {
                var seg = db.SeguimientosAdopcion.FirstOrDefault(s => s.Id == seguimientoId);
                if (seg == null) return false;
                seg.EstadoRevision = "Revisado";
                seg.ObservacionAdmin = comentarioAdmin;
                db.SubmitChanges();
                return true;
            }
        }
    }
}