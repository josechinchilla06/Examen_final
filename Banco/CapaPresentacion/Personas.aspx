<%@ Page Title="Personas" Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeBehind="Personas.aspx.cs" Inherits="Banco.CapaPresentacion.Personas" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
<section class="panel">
<p class="eyebrow">GESTIÓN DEL SISTEMA</p>
<h1>Mantenimiento de Personas</h1>

<asp:HiddenField ID="hfId" runat="server" />

<label>Nombre</label>
<asp:TextBox ID="txtNombre" runat="server" CssClass="field-light"></asp:TextBox>

<label>Teléfono</label>
<asp:TextBox ID="txtTelefono" runat="server" CssClass="field-light"></asp:TextBox>

<label>Tipo</label>
<asp:DropDownList ID="ddlTipo" runat="server" CssClass="field-light"></asp:DropDownList>

<asp:Button ID="btnAgregar" runat="server" Text="Agregar" CssClass="action" OnClick="btnAgregar_Click" />
<asp:Button ID="btnModificar" runat="server" Text="Modificar" CssClass="action" OnClick="btnModificar_Click" />
<asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="action" OnClick="btnLimpiar_Click" />
<br /><br />
<asp:Label ID="lblMensaje" runat="server"></asp:Label>
<br /><br />

<asp:GridView ID="gvPersonas" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="idPersona" OnSelectedIndexChanged="gvPersonas_SelectedIndexChanged" OnRowDeleting="gvPersonas_RowDeleting">
<Columns>
<asp:BoundField DataField="idPersona" HeaderText="Código" />
<asp:BoundField DataField="nombre" HeaderText="Nombre" />
<asp:BoundField DataField="telefono" HeaderText="Teléfono" />
<asp:BoundField DataField="tipoDescripcion" HeaderText="Tipo" />
<asp:CommandField ShowSelectButton="True" SelectText="Editar" />
<asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
</Columns>
</asp:GridView>

</section>
</asp:Content>
