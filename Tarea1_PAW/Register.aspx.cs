using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea1_PAW
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Registrar jQuery para Web Forms (necesario para Unobtrusive Validation)
            ScriptManager.ScriptResourceMapping.AddDefinition(
                "jquery",
                new ScriptResourceDefinition
                {
                    Path = "~/Scripts/jquery-3.6.0.min.js", // puede existir o no, solo no puede ser null
                    DebugPath = "~/Scripts/jquery-3.6.0.js",
                    CdnPath = "https://code.jquery.com/jquery-3.6.0.min.js",
                    CdnDebugPath = "https://code.jquery.com/jquery-3.6.0.js",
                    LoadSuccessExpression = "window.jQuery"
                });
        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string nombre = txtNombreCompleto.Text.Trim();
                string correo = txtCorreo.Text.Trim();
                string telefono = txtTelefono.Text.Trim();
                string usuario = txtUsuario.Text.Trim();
                string password = txtPassword.Text;
                string passwordConfirmar = txtConfirmPassword.Text;
                string fechaNacimiento = txtFechaNac.Text;

                // Verificar duplicados en la lista
                bool existe = Global.UsuariosRegistrados.Any(u =>
                    u.Correo.Equals(correo, StringComparison.OrdinalIgnoreCase)
                    || u.UsuarioNombre.Equals(usuario, StringComparison.OrdinalIgnoreCase));

                if (existe)
                {
                    lblMensaje.Text = "El correo o usuario ya está registrado.";
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                if(password != passwordConfirmar)
                {
                    lblMensaje.Text = "Las contraseñas no coinciden.";
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                // Registrar en memoria
                var nuevo = new Usuario
                {
                    NombreCompleto = nombre,
                    Correo = correo,
                    Telefono = telefono,
                    UsuarioNombre = usuario,
                    Password = password,
                    FechaNacimiento = DateTime.Parse(fechaNacimiento),
                    Direccion = "NA"
                };
                Global.UsuariosRegistrados.Add(nuevo);

                lblMensaje.Text = "Usuario registrado con éxito.";
                lblMensaje.ForeColor = System.Drawing.Color.Green;

                LimpiarFormulario();
            }
        }

        private void LimpiarFormulario()
        {
            txtNombreCompleto.Text = txtCorreo.Text = txtUsuario.Text = txtTelefono.Text = txtFechaNac.Text = "";
            txtPassword.Text = txtConfirmPassword.Text = "";
            chkTerminos.Checked = false;
        }
    }
}