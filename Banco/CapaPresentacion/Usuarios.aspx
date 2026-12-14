<%@ Page Title="Usuarios" Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeBehind="Usuarios.aspx.cs" Inherits="Banco.CapaPresentacion.Usuarios" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="panel">
        <h1>Mantenimiento de Usuarios</h1>
        <asp:HiddenField ID="hfId" runat="server" />
        <label>Correo</label>
        <asp:TextBox ID="txtCorreo" runat="server" CssClass="field-light" MaxLength="100"></asp:TextBox>
        <label>Contraseña (al modificar, vacía = no cambia)</label>
        <asp:TextBox ID="txtClave" runat="server" CssClass="field-light" TextMode="Password"></asp:TextBox>
        <label>Rol</label>
        <asp:DropDownList ID="ddlRol" runat="server" CssClass="field-light"></asp:DropDownList>
        <label>Persona</label>
        <asp:DropDownList ID="ddlPersona" runat="server" CssClass="field-light"></asp:DropDownList>
        <asp:Button ID="btnAgregar" runat="server" Text="Agregar" CssClass="action" OnClick="btnAgregar_Click" />
        <asp:Button ID="btnModificar" runat="server" Text="Modificar" CssClass="action" OnClick="btnModificar_Click" />
        <p><asp:Label ID="lblMensaje" runat="server"></asp:Label></p>
        <asp:GridView ID="gvUsuarios" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="idUsuario" OnSelectedIndexChanged="gvUsuarios_Selected" OnRowDeleting="gvUsuarios_Deleting">
            <Columns>
                <asp:BoundField DataField="correo" HeaderText="Correo" />
                <asp:BoundField DataField="nombrePersona" HeaderText="Persona" />
                <asp:BoundField DataField="rolDescripcion" HeaderText="Rol" />
                <asp:CommandField ShowSelectButton="True" SelectText="Editar" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
            </Columns>
        </asp:GridView>
    </section>
</asp:Content>