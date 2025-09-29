<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MenuPrincipal.aspx.cs" Inherits="Tarea1_PAW.MenuPrincipal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Página Principal</title>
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
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
        }

        .btn:hover {
            background-color: #c82333;
        }

        .menu-area {
            margin-top: 50px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <h1>TiendaTech 🖥️</h1>
        </header>

        <div class="menu-area">
            <h2>Bienvenido <%: Context.User.Identity.Name %></h2>

            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/SeleccionadorProductos.aspx" CssClass="link-button">
                Buscar Productos
            </asp:HyperLink>

            <br />

            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/EditarPerfil.aspx" CssClass="link-button">
                Editar Perfil
            </asp:HyperLink>

            <br /><br />
            <asp:Button ID="btnLogout" runat="server" Text="Cerrar sesión" CssClass="btn" OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>
