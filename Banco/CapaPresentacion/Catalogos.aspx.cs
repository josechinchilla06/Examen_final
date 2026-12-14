using System;
using System.Data;
using System.Web.UI.WebControls;
using Banco.CapaLogica;

namespace Banco.CapaPresentacion
{
    public partial class Catalogos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["idUsuario"] == null) { Response.Redirect("../Login.aspx"); return; }
            if (Convert.ToString(Session["rol"]) != "Administrador") { Response.Redirect("Inicio.aspx"); return; }
            if (!IsPostBack) { CargarRoles(); CargarTipos(); }
        }

        // ---------- ROLES ----------
        void CargarRoles()
        {
            gvRoles.DataSource = CatalogoLogica.Roles();
            gvRoles.DataBind();
            txtRol.Text = "";
            hfRol.Value = "";
        }

        protected void btnAgregarRol_Click(object sender, EventArgs e)
        {
            if (txtRol.Text.Trim() == "") { lblRol.Text = "Escriba el rol."; return; }
            try { CatalogoLogica.AgregarRol(txtRol.Text.Trim()); lblRol.Text = "Agregado."; CargarRoles(); }
            catch (Exception) { lblRol.Text = "No se pudo agregar (¿ya existe?)."; }
        }

        protected void btnModificarRol_Click(object sender, EventArgs e)
        {
            if (hfRol.Value == "" || txtRol.Text.Trim() == "") { lblRol.Text = "Elija un rol con Editar."; return; }
            try { CatalogoLogica.ModificarRol(Convert.ToInt32(hfRol.Value), txtRol.Text.Trim()); lblRol.Text = "Modificado."; CargarRoles(); }
            catch (Exception) { lblRol.Text = "No se pudo modificar."; }
        }

        protected void gvRoles_Selected(object sender, EventArgs e)
        {
            GridViewRow fila = gvRoles.SelectedRow;
            string nombre = Server.HtmlDecode(fila.Cells[1].Text);
            if (nombre == "Administrador") { lblRol.Text = "Ese rol no se puede cambiar."; hfRol.Value = ""; return; }
            hfRol.Value = gvRoles.SelectedDataKey.Value.ToString();
            txtRol.Text = nombre;
        }

        protected void gvRoles_Deleting(object sender, GridViewDeleteEventArgs e)
        {
            if (Server.HtmlDecode(gvRoles.Rows[e.RowIndex].Cells[1].Text) == "Administrador") { lblRol.Text = "Ese rol no se puede borrar."; return; }
            try { CatalogoLogica.EliminarRol(Convert.ToInt32(gvRoles.DataKeys[e.RowIndex].Value)); lblRol.Text = "Borrado."; CargarRoles(); }
            catch (Exception) { lblRol.Text = "No se puede borrar: está en uso."; }
        }

        // ---------- TIPOS ----------
        void CargarTipos()
        {
            gvTipos.DataSource = CatalogoLogica.Tipos();
            gvTipos.DataBind();
            txtTipo.Text = "";
            hfTipo.Value = "";
        }

        protected void btnAgregarTipo_Click(object sender, EventArgs e)
        {
            if (txtTipo.Text.Trim() == "") { lblTipo.Text = "Escriba el tipo."; return; }
            try { CatalogoLogica.AgregarTipo(txtTipo.Text.Trim()); lblTipo.Text = "Agregado."; CargarTipos(); }
            catch (Exception) { lblTipo.Text = "No se pudo agregar (¿ya existe?)."; }
        }

        protected void btnModificarTipo_Click(object sender, EventArgs e)
        {
            if (hfTipo.Value == "" || txtTipo.Text.Trim() == "") { lblTipo.Text = "Elija un tipo con Editar."; return; }
            try { CatalogoLogica.ModificarTipo(Convert.ToInt32(hfTipo.Value), txtTipo.Text.Trim()); lblTipo.Text = "Modificado."; CargarTipos(); }
            catch (Exception) { lblTipo.Text = "No se pudo modificar."; }
        }

        protected void gvTipos_Selected(object sender, EventArgs e)
        {
            hfTipo.Value = gvTipos.SelectedDataKey.Value.ToString();
            txtTipo.Text = Server.HtmlDecode(gvTipos.SelectedRow.Cells[1].Text);
        }

        protected void gvTipos_Deleting(object sender, GridViewDeleteEventArgs e)
        {
            try { CatalogoLogica.EliminarTipo(Convert.ToInt32(gvTipos.DataKeys[e.RowIndex].Value)); lblTipo.Text = "Borrado."; CargarTipos(); }
            catch (Exception) { lblTipo.Text = "No se puede borrar: está en uso."; }
        }
    }
}