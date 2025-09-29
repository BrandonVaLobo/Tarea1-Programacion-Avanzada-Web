<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditarPerfil.aspx.cs" Inherits="Tarea1_PAW.EditarPerfil" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Editar Perfil</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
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

        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
            color: #444;
        }

        .input {
            width: 250px;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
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

        .error {
            color: red;
            font-size: 12px;
            display: block;
            margin-top: 3px;
        }

        #mensaje {
            margin-top: 15px;
            font-weight: bold;
        }

        .form-area {
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <h1>Tienda Tech 🖥️</h1>
        </header>

        <div class="form-area">
            <h2>Editar Perfil</h2>

            <label for="txtNombre">Nombre:</label>
            <input type="text" id="txtNombre" class="input" />
            <span id="errNombre" class="error"></span>

            <label for="txtTelefono">Teléfono:</label>
            <input type="text" id="txtTelefono" class="input" />
            <span id="errTelefono" class="error"></span>

            <label for="txtCorreo">Correo:</label>
            <input type="text" id="txtCorreo" class="input" />
            <span id="errCorreo" class="error"></span>

            <label for="txtDireccion">Dirección:</label>
            <input type="text" id="txtDireccion" class="input" />
            <span id="errDireccion" class="error"></span>

            <br />
            <button type="button" id="btnGuardar" class="btn">Guardar</button>

            <div id="mensaje"></div>

            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/MenuPrincipal.aspx" CssClass="link-button">Volver al Menú Principal</asp:HyperLink>
        </div>
    </form>
</body>
</html>

<script type="text/javascript">
    // precargar datos actuales al entrar
    $(document).ready(function () {
        $.ajax({
            type: "POST",
            url: "EditarPerfil.aspx/ObtenerPerfilActual",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (data) {
                var u = data.d;
                if (u != null) {
                    $("#txtNombre").val(u.NombreCompleto);
                    $("#txtTelefono").val(u.Telefono);
                    $("#txtCorreo").val(u.Correo);
                    $("#txtDireccion").val(u.Direccion);
                }
            }
        });
    });

    $(function () {

        function validarNombre() {
            var nombre = $("#txtNombre").val(); 
            var regex = /^[A-Za-zÁÉÍÓÚáéíóúñÑ\s]{3,}$/;
            if (!regex.test(nombre)) {
                $("#errNombre").text("Ingrese solo letras y mínimo 3 caracteres");
                $("#txtNombre").addClass("error-border");
                return false;
            } else {
                $("#errNombre").text("");
                $("#txtNombre").removeClass("error-border");
                return true;
            }
        }

        function validarCorreo() {
            var correo = $("#txtCorreo").val(); 
            var regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!regex.test(correo)) {
                $("#errCorreo").text("Formato de correo inválido");
                $("#txtCorreo").addClass("error-border");
                return false;
            } else {
                $("#errCorreo").text("");
                $("#txtCorreo").removeClass("error-border");
                return true;
            }
        }

        function validarTelefono() {
            var tel = $("#txtTelefono").val(); 
            var regex = /^\+?\d{8,15}$/;

            if (!regex.test(tel)) {
                $("#errTelefono").text("Teléfono inválido (8 a 15 dígitos, opcional +)");
                $("#txtTelefono").addClass("error-border");
                return false;
            } else {
                $("#errTelefono").text("");
                $("#txtTelefono").removeClass("error-border");
                return true;
            }
        }

        function validarDireccion() {
            var direccion = $("#txtDireccion").val().trim();

            if (direccion.length < 5) {  
                $("#errDireccion").text("Ingrese una dirección válida (mínimo 5 caracteres)");
                $("#txtDireccion").addClass("error-border");
                return false;
            } else {
                $("#errDireccion").text("");
                $("#txtDireccion").removeClass("error-border");
                return true;
            }
        }

        $(document).ready(function () {
            $("#txtNombre").blur(validarNombre);

            $("#form1").submit(function () {
                return validarNombre(); 
            });
        });

        $(document).ready(function () {
            $("#txtCorreo").blur(validarCorreo);

            $("#form1").submit(function () {
                return validarCorreo(); 
            });
        });

        $(document).ready(function () {
            $("#txtTelefono").blur(validarTelefono);

            $("#form1").submit(function () {
                return validarTelefono(); 
            });
        });

        $(document).ready(function () {
            $("#txtDireccion").blur(validarDireccion);

            $("#form1").submit(function () {
                return validarDireccion(); 
            });
        });
    });

    $("#btnGuardar").click(function () {
        var errores = false;
        $("input").each(function () {
            if ($(this).val().trim() === "") {
                $(this).next(".error").text("Campo requerido");
                errores = true;
            }
        });
        if (errores) return;

        var usuario = {
            NombreCompleto: $("#txtNombre").val(),
            Telefono: $("#txtTelefono").val(),
            Correo: $("#txtCorreo").val(),
            Direccion: $("#txtDireccion").val()
        };

        $.ajax({
            type: "POST",
            url: "EditarPerfil.aspx/ActualizarPerfil",
            data: JSON.stringify({ u: usuario }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                if (response.d === "OK") {
                    $("#mensaje").html("<span style='color:green;'>¡Tus datos han sido actualizados correctamente!</span>");
                    setTimeout(function () { $("#mensaje").html(""); }, 3000);
                } else {
                    $("#mensaje").html("<span style='color:red;'>" + response.d + "</span>");
                }
            },
            error: function () {
                $("#mensaje").html("<span style='color:red;'>Error al actualizar</span>");
            }
        });
    });
</script>