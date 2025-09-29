using System;
using System.Collections.Generic;

namespace Tarea1_PAW // cambia MiWebFormsApp por el namespace que te ponga VS
{
    public class Global : System.Web.HttpApplication
    {
        public static List<Usuario> UsuariosRegistrados = new List<Usuario>();

        protected void Application_Start(object sender, EventArgs e)
        {
            UsuariosRegistrados = new List<Usuario>();

            // agregar el admin por defecto
            UsuariosRegistrados.Add(new Usuario
            {
                NombreCompleto = "Administrador del sistema",
                Correo = "admin@correo.com",
                Telefono = "88888888",
                UsuarioNombre = "admin",
                Password = "123",
                FechaNacimiento = new DateTime(1950, 1, 1),
                Direccion = "NA"
            });
        }
    }
}