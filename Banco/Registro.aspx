<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="Banco.Registro" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Registro</title>
    <link href="css/app.css" rel="stylesheet" />
</head>
<body class="login-bg">
    <form id="form1" runat="server">
        <main class="login-card">
            <h1>Crear cuenta</h1>
            <label>Nombre</label>
            <asp:TextBox ID="txtNombre" runat="server" CssClass="field" MaxLength="100" />
            <label>Correo</label>
            <asp:TextBox ID="txtCorreo" runat="server" CssClass="field" TextMode="Email" MaxLength="100" />
            <label>Contraseña</label>
            <asp:TextBox ID="txtClave" runat="server" CssClass="field" TextMode="Password" />
            <asp:Button ID="btnRegistrar" runat="server" Text="Registrarme" CssClass="primary-btn" OnClick="btnRegistrar_Click" />
            <asp:Label ID="lblMensaje" runat="server" CssClass="error" />
            <p><a href="Login.aspx" style="color:white">Volver a iniciar sesión</a></p>
        </main>
    </form>
</body>
</html>