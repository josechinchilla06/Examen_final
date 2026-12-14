<%@ Page Title="Administración" Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeBehind="Administracion.aspx.cs" Inherits="Banco.CapaPresentacion.Administracion" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="panel">
        <p class="eyebrow">GESTIÓN DEL SISTEMA</p>
        <h1>Administración</h1>
        <div class="tiles">
            <article class="tile">
                <h3>Roles y tipos</h3>
                <a href="Catalogos.aspx">Abrir módulo →</a>
            </article>
            <article class="tile">
                <h3>Personas y usuarios</h3>
                <a href="Personas.aspx">Abrir Personas →</a>
                <br /><a href="Usuarios.aspx">Abrir Usuarios →</a>
            </article>
            <article class="tile">
    <h3>Preguntas y respuestas</h3>
    <a href="AdminPreguntas.aspx">Abrir módulo →</a>
</article>
        </div>
    </section>
</asp:Content>