using System;
using System.Data;
using System.Web.UI.WebControls;
using Banco.CapaLogica;

namespace Banco.CapaPresentacion
{
    public partial class Usuarios : System.Web.UI.Page
    {
        protected HiddenField hfId;
        protected TextBox txtCorreo, txtClave;
        protected DropDownList ddlRol, ddlPersona;
        protected Label lblMensaje;
        protected GridView gvUsuarios;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["idUsuario"] == null) { Response.Redirect("../Login.aspx"); return; }
            if (Convert.ToString(Session["rol"]) != "Administrador") { Response.Redirect("Inicio.aspx"); return; }
            if (!IsPostBack) { CargarListas(); CargarGrid(); }
        }

        void CargarListas()
        {
            ddlRol.DataSource = CatalogoLogica.Roles();
            ddlRol.DataTextField = "Descripcion";
            ddlRol.DataValueField = "idRol";
            ddlRol.DataBind();

            ddlPersona.DataSource = Persona_Logica.Listar();
            ddlPersona.DataTextField = "nombre";
            ddlPersona.DataValueField = "idPersona";
            ddlPersona.DataBind();
        }

        void CargarGrid()
        {
            gvUsuarios.DataSource = UsuarioLogica.Listar();
            gvUsuarios.DataBind();
            txtCorreo.Text = "";
            hfId.Value = "";
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (txtCorreo.Text.Trim() == "" || txtClave.Text == "") { lblMensaje.Text = "Escriba correo y contraseña."; return; }
            try
            {
                UsuarioLogica.Agregar(txtCorreo.Text.Trim(), txtClave.Text,
                    Convert.ToInt32(ddlRol.SelectedValue), Convert.ToInt32(ddlPersona.SelectedValue));
                lblMensaje.Text = "Usuario agregado.";
                CargarGrid();
            }
            catch (Exception) { lblMensaje.Text = "No se pudo agregar (¿el correo ya existe?)."; }
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            if (hfId.Value == "" || txtCorreo.Text.Trim() == "") { lblMensaje.Text = "Elija un usuario con Editar."; return; }
            try
            {
                UsuarioLogica.Modificar(Convert.ToInt32(hfId.Value), txtCorreo.Text.Trim(), txtClave.Text,
                    Convert.ToInt32(ddlRol.SelectedValue), Convert.ToInt32(ddlPersona.SelectedValue));
                lblMensaje.Text = "Usuario modificado.";
                CargarGrid();
            }
            catch (Exception) { lblMensaje.Text = "No se pudo modificar."; }
        }

        protected void gvUsuarios_Selected(object sender, EventArgs e)
        {
            DataTable t = UsuarioLogica.Buscar(Convert.ToInt32(gvUsuarios.SelectedDataKey.Value));
            if (t.Rows.Count == 1)
            {
                hfId.Value = t.Rows[0]["idUsuario"].ToString();
                txtCorreo.Text = t.Rows[0]["correo"].ToString();
                ddlRol.SelectedValue = t.Rows[0]["idRol"].ToString();
                ddlPersona.SelectedValue = t.Rows[0]["idPersona"].ToString();
            }
        }

        protected void gvUsuarios_Deleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvUsuarios.DataKeys[e.RowIndex].Value);
            if (id == Convert.ToInt32(Session["idUsuario"])) { lblMensaje.Text = "No puede borrar su propio usuario."; return; }
            try { UsuarioLogica.Eliminar(id); lblMensaje.Text = "Usuario borrado."; CargarGrid(); }
            catch (Exception) { lblMensaje.Text = "No se puede borrar: tiene exámenes."; }
        }
    }
}