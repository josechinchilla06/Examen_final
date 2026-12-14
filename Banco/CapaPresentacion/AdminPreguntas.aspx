<%@ Page Title="Preguntas y respuestas" Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeBehind="AdminPreguntas.aspx.cs" Inherits="Banco.CapaPresentacion.AdminPreguntas" %>
<asp:Content ID="c" ContentPlaceHolderID="MainContent" runat="server">
    <section class="panel">
        <h1>Preguntas</h1>
        <asp:HiddenField ID="hfPregunta" runat="server" />
        <asp:TextBox ID="txtPregunta" runat="server" CssClass="field-light" MaxLength="300" placeholder="Texto de la pregunta"></asp:TextBox>
        <asp:Button ID="btnAgregar" runat="server" Text="Agregar" CssClass="action" OnClick="btnAgregar_Click" />
        <asp:Button ID="btnModificar" runat="server" Text="Modificar" CssClass="action" OnClick="btnModificar_Click" />
        <p><asp:Label ID="lblMensaje" runat="server"></asp:Label></p>
        <asp:GridView ID="gvPreguntas" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="idPregunta" OnSelectedIndexChanged="gvPreguntas_Selected" OnRowDeleting="gvPreguntas_Deleting">
            <Columns>
                <asp:BoundField DataField="idPregunta" HeaderText="Código" />
                <asp:BoundField DataField="Descripcion" HeaderText="Pregunta" />
                <asp:CommandField ShowSelectButton="True" SelectText="Editar" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
            </Columns>
        </asp:GridView>
    </section>
    <br />
    <asp:Panel ID="pnlRespuestas" runat="server" CssClass="panel" Visible="false">
        <h2>Respuestas de la pregunta elegida</h2>
        <asp:HiddenField ID="hfRespuesta" runat="server" />
        <asp:TextBox ID="txtRespuesta" runat="server" CssClass="field-light" MaxLength="250" placeholder="Texto de la respuesta"></asp:TextBox>
        <asp:CheckBox ID="chkCorrecta" runat="server" Text="Es la correcta" />
        <br /><br />
        <asp:Button ID="btnAgregarR" runat="server" Text="Agregar" CssClass="action" OnClick="btnAgregarR_Click" />
        <asp:Button ID="btnModificarR" runat="server" Text="Modificar" CssClass="action" OnClick="btnModificarR_Click" />
        <p><asp:Label ID="lblRespuesta" runat="server"></asp:Label></p>
        <asp:GridView ID="gvRespuestas" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="idRespuesta" OnSelectedIndexChanged="gvRespuestas_Selected" OnRowDeleting="gvRespuestas_Deleting">
            <Columns>
                <asp:BoundField DataField="DescripcionRespuesta" HeaderText="Respuesta" />
                <asp:BoundField DataField="correcta" HeaderText="Correcta" />
                <asp:CommandField ShowSelectButton="True" SelectText="Editar" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
            </Columns>
        </asp:GridView>
    </asp:Panel>
</asp:Content>