<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Tarea1_PAW.Register" %>

<!DOCTYPE html>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 0;
        text-align: center;
    }

    header {
        background-color: #1e2a38;
        color: white;
        padding: 20px;
    }

    h2 {
        margin-top: 30px;
        color: #333;
    }


    .input {
        width: 250px;
        padding: 8px;
        margin: 5px 0;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    .error {
        color: red;
        font-size: 12px;
        display: block;
        margin-bottom: 8px;
    }

    .link-button {
        display: inline-block;
        margin: 15px;
        padding: 10px 20px;
        background-color: #007bff;
        color: white !important;
        border-radius: 6px;
        text-decoration: none;
        font-size: 14px;
    }

    .link-button:hover {
        background-color: #0056b3;
    }

    .form-area {
        margin-top: 50px;
    }

    .btn {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 6px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #218838;
    }
</style>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Registro</title>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <h1>Tienda Tech 🖥️</h1>
        </header>

        <div class="form-area">
            <asp:HyperLink ID="lnkRegistro" runat="server" NavigateUrl="~/Home.aspx" CssClass="link-button">Home</asp:HyperLink>

            <h2>Registro de Usuario</h2>

            <p>Nombre completo</p>
            <asp:TextBox ID="txtNombreCompleto" runat="server" CssClass="input" placeholder="Nombre completo"></asp:TextBox>
            <span class="error" id="errNombre"></span>

            <p>Correo electrónico</p>
            <asp:TextBox ID="txtCorreo" runat="server" CssClass="input" placeholder="Correo electrónico"></asp:TextBox>
            <span class="error" id="errCorreo"></span>

            <p>Teléfono</p>
            <asp:TextBox ID="txtTelefono" runat="server" CssClass="input" placeholder="Número de teléfono"></asp:TextBox>
            <span class="error" id="errTelefono"></span>

            <p>Nombre de usuario</p>
            <asp:TextBox ID="txtUsuario" runat="server" CssClass="input" placeholder="Nombre de usuario"></asp:TextBox>
            <span class="error" id="errUsuario"></span>

            <p>Contraseña</p>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" placeholder="Contraseña"></asp:TextBox>
            <span class="error" id="errPassword"></span>

            <p>Confirmar contraseña</p>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input" placeholder="Confirmar contraseña"></asp:TextBox>
            <span class="error" id="errConfirmar"></span>

            <p>Fecha Nacimiento</p>
            <asp:TextBox ID="txtFechaNac" runat="server" TextMode="Date" CssClass="input"></asp:TextBox>
            <span class="error" id="errFecha"></span>

            <br /><br />
            <asp:CheckBox ID="chkTerminos" runat="server" Text="Acepto términos y condiciones" />
            <span class="error" id="errTerminos"></span>

            <br /><br />
            <asp:Button ID="btnRegistrar" runat="server" Text="Registrarme" CssClass="btn" OnClick="btnRegistrar_Click" />

            <br /><br />
            <asp:Label ID="lblMensaje" runat="server" Text=" "></asp:Label>
        </div>
    </form>
</body>
</html>


<script type="text/javascript">
    function ValidarTerminos(sender, args) {
        args.IsValid = document.getElementById('<%= chkTerminos.ClientID %>').checked;
    }
</script>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(function () {

        function validarNombre() {
            var nombre = $("#<%=txtNombreCompleto.ClientID%>").val();
            var regex = /^[A-Za-zÁÉÍÓÚáéíóúñÑ\s]{3,}$/;
            if (!regex.test(nombre)) {
                $("#errNombre").text("Ingrese solo letras y mínimo 3 caracteres");
                $("#<%=txtNombreCompleto.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errNombre").text("");
                $("#<%=txtNombreCompleto.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarCorreo() {
            var correo = $("#<%=txtCorreo.ClientID%>").val();
            var regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!regex.test(correo)) {
                $("#errCorreo").text("Formato de correo inválido");
                $("#<%=txtCorreo.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errCorreo").text("");
                $("#<%=txtCorreo.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarTelefono() {
            var tel = $("#<%=txtTelefono.ClientID%>").val();
            var regex = /^\+?\d{8,15}$/;
            if (!regex.test(tel)) {
                $("#errTelefono").text("Teléfono inválido (8 a 15 dígitos, opcional +)");
                $("#<%=txtTelefono.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errTelefono").text("");
                $("#<%=txtTelefono.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarUsuario() {
            var user = $("#<%=txtUsuario.ClientID%>").val();
            var regex = /^[A-Za-z0-9]+$/;
            if (!regex.test(user)) {
                $("#errUsuario").text("Nombre de usuario solo alfanumérico, sin espacios");
                $("#<%=txtUsuario.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errUsuario").text("");
                $("#<%=txtUsuario.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarPassword() {
            var pass = $("#<%=txtPassword.ClientID%>").val();
            var regex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\w\s]).{8,}$/;
            if (!regex.test(pass)) {
                $("#errPassword").text("Contraseña débil: 8+ caracteres, mayús, minús, número y especial");
                $("#<%=txtPassword.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errPassword").text("");
                $("#<%=txtPassword.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarConfirmar() {
            var pass = $("#<%=txtPassword.ClientID%>").val();
            var conf = $("#<%=txtConfirmPassword.ClientID%>").val();
            if (pass !== conf || conf === "") {
                $("#errConfirmar").text("Las contraseñas no coinciden");
                $("#<%=txtConfirmPassword.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errConfirmar").text("");
                $("#<%=txtConfirmPassword.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarFecha() {
            var fecha = $("#<%=txtFechaNac.ClientID%>").val();
            if (fecha === "") {
                $("#errFecha").text("Seleccione su fecha de nacimiento");
                $("#<%=txtFechaNac.ClientID%>").addClass("error-border");
                return false;
            }
            var nacimiento = new Date(fecha);
            var hoy = new Date();
            var edad = hoy.getFullYear() - nacimiento.getFullYear();
            if (edad < 18 || (edad === 18 && hoy < new Date(hoy.getFullYear(), nacimiento.getMonth(), nacimiento.getDate()))) {
                $("#errFecha").text("Debe tener al menos 18 años");
                $("#<%=txtFechaNac.ClientID%>").addClass("error-border");
                return false;
            } else {
                $("#errFecha").text("");
                $("#<%=txtFechaNac.ClientID%>").removeClass("error-border");
                return true;
            }
        }

        function validarTerminos() {
            if (!$("#<%=chkTerminos.ClientID%>").prop("checked")) {
                $("#errTerminos").text("Debe aceptar términos y condiciones");
                return false;
            } else {
                $("#errTerminos").text("");
                return true;
            }
        }

        // Eventos en tiempo real
        $("#<%=txtNombreCompleto.ClientID%>").on("blur keyup", validarNombre);
        $("#<%=txtCorreo.ClientID%>").on("blur keyup", validarCorreo);
        $("#<%=txtTelefono.ClientID%>").on("blur keyup", validarTelefono);
        $("#<%=txtUsuario.ClientID%>").on("blur keyup", validarUsuario);
        $("#<%=txtPassword.ClientID%>").on("blur keyup", validarPassword);
        $("#<%=txtConfirmPassword.ClientID%>").on("blur keyup", validarConfirmar);
        $("#<%=txtFechaNac.ClientID%>").on("blur change", validarFecha);
        $("#<%=chkTerminos.ClientID%>").on("change", validarTerminos);

        // Al enviar
        $("#<%=btnRegistrar.ClientID%>").click(function (e) {
            var ok = validarNombre() & validarCorreo() & validarTelefono() & validarUsuario() &
                validarPassword() & validarConfirmar() & validarFecha() & validarTerminos();
            if (!ok) {
                e.preventDefault(); // evita el postback si hay errores
                alert("Corrija los errores antes de continuar");
            }
        });

    });
</script>
