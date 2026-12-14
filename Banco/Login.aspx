<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Banco.Login" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>ExamenUH | Iniciar sesión</title>
    <link href="css/app.css" rel="stylesheet" />
</head>
<body class="login-bg">
    <form id="form1" runat="server">
        <main class="login-card">
            <div class="brand-mark">✦</div>
            <p class="eyebrow">PLATAFORMA ACADÉMICA</p>
            <h1>Bienvenido</h1>
            <p class="muted">Inicia sesión para continuar con tus exámenes</p>
            <label>Correo electrónico</label>
            <asp:TextBox ID="txtusuario" runat="server" CssClass="field" TextMode="Email" placeholder="correo@ejemplo.com" required="required" />
            <label>Contraseña</label>
            <asp:TextBox ID="txtcontrasena" runat="server" CssClass="field" TextMode="Password" placeholder="Tu contraseña" required="required" />
            <asp:Button ID="btnLogin" runat="server" Text="Iniciar sesión" CssClass="primary-btn" OnClick="btnLogin_Click" />
            <asp:Label ID="lblError" runat="server" CssClass="error" />
            <p><a href="Registro.aspx" style="color:white">¿No tenés cuenta? Registrate</a></p>
            <small>ExamenUH · Universidad Hispanoamericana</small>
        </main>
    </form>
</body>
</html>