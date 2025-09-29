<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Tarea1_PAW.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Inicio de Sesión</title>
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

        .form-area {
            margin-top: 50px;
        }

        .error-message {
            color: red;
            font-size: 12px;
            margin-top: 10px;
            display: block;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <h1>Tienda Tech 🖥️</h1>
        </header>

        <div class="form-area">
            <asp:HyperLink ID="lnkHome" runat="server" NavigateUrl="~/Home.aspx" CssClass="link-button">Home</asp:HyperLink>

            <h2>Inicio de Sesión</h2>

            <asp:Label runat="server" Text="Usuario:" /><br />
            <asp:TextBox ID="txtUsuario" runat="server" CssClass="input" placeholder="Usuario"></asp:TextBox><br /><br />

            <asp:Label runat="server" Text="Contraseña:" /><br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" placeholder="Contraseña"></asp:TextBox><br /><br />

            <asp:Button ID="btnLogin" runat="server" Text="Ingresar" CssClass="btn" OnClick="btnLogin_Click" />

            <asp:Label ID="lblMensaje" runat="server" CssClass="error-message"></asp:Label>
        </div>
    </form>
</body>
</html>
