using System;
using System.Data;
using System.Web.UI.WebControls;
using Banco.CapaLogica;

namespace Banco.CapaPresentacion
{
    public partial class Personas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // solo entra el administrador
            if (Session["idUsuario"] == null)
            {
                Response.Redirect("../Login.aspx");
                return;
            }
            if (Convert.ToString(Session["rol"]) != "Administrador")
            {
                Response.Redirect("Inicio.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarTipos();
                CargarGrid();
            }
        }

        void CargarTipos()
        {
            ddlTipo.DataSource = Persona_Logica.Tipos();
            ddlTipo.DataTextField = "descripcion";
            ddlTipo.DataValueField = "idTipo";
            ddlTipo.DataBind();
        }

        void CargarGrid()
        {
            gvPersonas.DataSource = Persona_Logica.Listar();
            gvPersonas.DataBind();
        }

        void Limpiar()
        {
            hfId.Value = "";
            txtNombre.Text = "";
            txtTelefono.Text = "";
            ddlTipo.SelectedIndex = 0;
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (txtNombre.Text.Trim() == "")
            {
                lblMensaje.Text = "Escriba el nombre de la persona.";
                return;
            }
            try
            {
                Persona_Logica.Agregar(txtNombre.Text.Trim(), txtTelefono.Text.Trim(), Convert.ToInt32(ddlTipo.SelectedValue));
                lblMensaje.Text = "Persona agregada.";
                Limpiar();
                CargarGrid();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo agregar la persona.";
            }
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            if (hfId.Value == "")
            {
                lblMensaje.Text = "Primero elija una persona con el botón Editar.";
                return;
            }
            if (txtNombre.Text.Trim() == "")
            {
                lblMensaje.Text = "Escriba el nombre de la persona.";
                return;
            }
            try
            {
                Persona_Logica.Modificar(Convert.ToInt32(hfId.Value), txtNombre.Text.Trim(), txtTelefono.Text.Trim(), Convert.ToInt32(ddlTipo.SelectedValue));
                lblMensaje.Text = "Persona modificada.";
                Limpiar();
                CargarGrid();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo modificar la persona.";
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
            lblMensaje.Text = "";
        }

        protected void gvPersonas_SelectedIndexChanged(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(gvPersonas.SelectedDataKey.Value);
            DataTable t = Persona_Logica.Buscar(id);
            if (t.Rows.Count == 1)
            {
                hfId.Value = id.ToString();
                txtNombre.Text = t.Rows[0]["nombre"].ToString();
                txtTelefono.Text = t.Rows[0]["telefono"].ToString();
                ddlTipo.SelectedValue = t.Rows[0]["idTipo"].ToString();
                lblMensaje.Text = "";
            }
        }

        protected void gvPersonas_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvPersonas.DataKeys[e.RowIndex].Value);
            try
            {
                Persona_Logica.Eliminar(id);
                lblMensaje.Text = "Persona borrada.";
                Limpiar();
                CargarGrid();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se puede borrar: la persona tiene un usuario asociado.";
            }
        }
    }
}
