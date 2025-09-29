using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea1_PAW
{
    public partial class EditarPerfil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("Login.aspx");
            }
        }

        [WebMethod(EnableSession = true)]
        public static Usuario ObtenerPerfilActual()
        {
            string nombreUsuario = HttpContext.Current.User.Identity.Name;

            var usuario = Global.UsuariosRegistrados.FirstOrDefault(u => u.UsuarioNombre == nombreUsuario);

            return usuario;
        }

        [WebMethod(EnableSession = true)]
        public static string ActualizarPerfil(Usuario u)
        {
            string nombreUsuario = HttpContext.Current.User.Identity.Name;

            var usuario = Global.UsuariosRegistrados.FirstOrDefault(x => x.UsuarioNombre == nombreUsuario);

            if (usuario != null)
            {
                usuario.NombreCompleto = u.NombreCompleto;
                usuario.Telefono = u.Telefono;
                usuario.Correo = u.Correo;
                usuario.Direccion = u.Direccion;
                return "OK";
            }
            return "Error: Usuario no encontrado";
        }
    }
}