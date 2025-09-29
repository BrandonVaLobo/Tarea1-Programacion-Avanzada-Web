using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea1_PAW
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && User.Identity.IsAuthenticated)
            {
                Response.Redirect("MenuPrincipal.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string usuario = txtUsuario.Text.Trim();
            string password = txtPassword.Text.Trim();
            Usuario user = Global.UsuariosRegistrados.FirstOrDefault(p => p.UsuarioNombre == usuario && p.Password == password);

            if (user != null)
            {
                // Crear ticket de autenticación
                FormsAuthenticationTicket ticket = new FormsAuthenticationTicket(
                    1,
                    usuario,
                    DateTime.Now,
                    DateTime.Now.AddMinutes(30), 
                    false,
                    "UsuarioNormal",
                    FormsAuthentication.FormsCookiePath);

                string hash = FormsAuthentication.Encrypt(ticket);
                HttpCookie cookie = new HttpCookie(FormsAuthentication.FormsCookieName, hash);
                Response.Cookies.Add(cookie);

                // Redirigir a la página principal
                Response.Redirect("MenuPrincipal.aspx");
            }
            else
            {
                lblMensaje.Text = "Usuario o contraseña incorrectos";
            }
        }
    }
}