<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Tarea1_PAW.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>TiendaTech - Home</title>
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

        .container {
            margin-top: 60px;
        }

        .link-button {
            display: inline-block;
            margin: 15px;
            padding: 12px 25px;
            background-color: #007bff;
            color: white !important;
            border-radius: 6px;
            text-decoration: none;
            font-size: 16px;
            transition: background-color 0.2s ease-in-out;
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
            <p>Bienvenido a nuestra tienda de tecnología</p>
        </header>

        <div class="container">
            <h2>Tarea 1 - Página de Inicio</h2>
            <br />

            <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="~/Login.aspx" CssClass="link-button">
                Iniciar Sesión
            </asp:HyperLink>

            <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="~/Register.aspx" CssClass="link-button">
                Registrarse
            </asp:HyperLink>
        </div>

    </form>
</body>
</html>