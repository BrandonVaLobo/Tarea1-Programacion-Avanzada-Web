<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SeleccionadorProductos.aspx.cs" Inherits="Tarea1_PAW.SeleccionadorProductos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Búsqueda de Productos</title>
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

        input {
            padding: 8px;
            width: 250px;
            border: 1px solid #000000;
        }

        #sugerencias {
            border: 1px solid #000000;
            max-width: 300px;
            position: absolute;
            background: white;
            z-index: 999;
            left: 50%;
            transform: translateX(-50%);
        }

        .sugerencia-item {
            padding: 5px;
            cursor: pointer;
        }

        .sugerencia-item:hover {
            background-color: #f0f0f0;
        }

        table {
            border-collapse: collapse;
            margin-top: 20px;
            margin-left: auto;
            margin-right: auto;
        }

        th, td {
            border: 1px solid #000000;
            padding: 6px;
        }

        .link-button {
            display: inline-block;
            margin-top: 20px;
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <h1>TiendaTech 🖥️</h1>
        </header>

        <h2>Búsqueda dinámica de productos</h2>

        <input type="text" id="txtBuscar" placeholder="Escribe un producto..." autocomplete="off" />
        <div id="sugerencias"></div>

        <!--Tabla que muestra el producto seleccionado -->
        <table id="tablaProducto" style="display:none;">
            <thead>
                <tr>
                    <th>ID Producto</th>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Cantidad</th>
                </tr>
            </thead>
            <tbody></tbody>
        </table>

        <br />
        <asp:HyperLink ID="lnkHome" runat="server" NavigateUrl="~/MenuPrincipal.aspx" CssClass="link-button">Volver al Menú Principal</asp:HyperLink>
    </form>
</body>
</html>


<script type="text/javascript">
    $(document).ready(function () {
        $("#txtBuscar").keyup(function () {
            var digitado = $(this).val().trim();
            if (digitado.length >= 2) {
                $.ajax({
                    type: "POST",
                    url: "SeleccionadorProductos.aspx/BuscarProductos",
                    data: JSON.stringify({ digitado: digitado }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        var data = response.d;
                        var html = "";
                        if (data.length > 0) {
                            $.each(data, function (i, item) {
                                html += "<div class='sugerencia-item'>" + item + "</div>";
                            });
                        } else {
                            html = "<div class='sugerencia-item'>No se encontraron productos</div>";
                        }
                        $("#sugerencias").html(html).show();
                    }
                });
            } else {
                $("#sugerencias").hide();
            }
        });

        $(document).on("click", ".sugerencia-item", function () {
            var texto = $(this).text();
            if (texto !== "No se encontraron productos") {
                $("#txtBuscar").val(texto);
                $("#sugerencias").hide();
                $.ajax({
                    type: "POST",
                    url: "SeleccionadorProductos.aspx/ObtenerProducto",
                    data: JSON.stringify({ nombre: texto }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        var producto = response.d;
                        if (producto) {
                            var fila = "<tr>" +
                                "<td>" + producto.IDProducto + "</td>" +
                                "<td>" + producto.Nombre + "</td>" +
                                "<td>" + producto.Descripcion + "</td>" +
                                "<td>" + producto.Cantidad + "</td>" +
                                "</tr>";
                            $("#tablaProducto tbody").html(fila);
                            $("#tablaProducto").show();
                        }
                    }
                });
            } else {
                $("#tablaProducto").hide();
            }
        });
    });
</script>