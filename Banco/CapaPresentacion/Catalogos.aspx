<%@ Page Title="Catálogos" Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeBehind="Catalogos.aspx.cs" Inherits="Banco.CapaPresentacion.Catalogos" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="panel">
        <h2>Roles</h2>
        <asp:HiddenField ID="hfRol" runat="server" />
        <asp:TextBox ID="txtRol" runat="server" CssClass="field-light" MaxLength="50" placeholder="Nombre del rol"></asp:TextBox>
        <asp:Button ID="btnAgregarRol" runat="server" Text="Agregar" CssClass="action" OnClick="btnAgregarRol_Click" />
        <asp:Button ID="btnModificarRol" runat="server" Text="Modificar" CssClass="action" OnClick="btnModificarRol_Click" />
        <p><asp:Label ID="lblRol" runat="server"></asp:Label></p>
        <asp:GridView ID="gvRoles" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="idRol" OnSelectedIndexChanged="gvRoles_Selected" OnRowDeleting="gvRoles_Deleting">
            <Columns>
                <asp:BoundField DataField="idRol" HeaderText="Código" />
                <asp:BoundField DataField="Descripcion" HeaderText="Rol" />
                <asp:CommandField ShowSelectButton="True" SelectText="Editar" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
            </Columns>
        </asp:GridView>
    </section>
    <br />
    <section class="panel">
        <h2>Tipos de persona</h2>
        <asp:HiddenField ID="hfTipo" runat="server" />
        <asp:TextBox ID="txtTipo" runat="server" CssClass="field-light" MaxLength="20" placeholder="Nombre del tipo"></asp:TextBox>
        <asp:Button ID="btnAgregarTipo" runat="server" Text="Agregar" CssClass="action" OnClick="btnAgregarTipo_Click" />
        <asp:Button ID="btnModificarTipo" runat="server" Text="Modificar" CssClass="action" OnClick="btnModificarTipo_Click" />
        <p><asp:Label ID="lblTipo" runat="server"></asp:Label></p>
        <asp:GridView ID="gvTipos" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="idTipo" OnSelectedIndexChanged="gvTipos_Selected" OnRowDeleting="gvTipos_Deleting">
            <Columns>
                <asp:BoundField DataField="idTipo" HeaderText="Código" />
                <asp:BoundField DataField="descripcion" HeaderText="Tipo" />
                <asp:CommandField ShowSelectButton="True" SelectText="Editar" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
            </Columns>
        </asp:GridView>
    </section>
</asp:Content>