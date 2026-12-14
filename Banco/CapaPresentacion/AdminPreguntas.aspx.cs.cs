using System;
using System.Data;
using System.Web.UI.WebControls;
using Banco.CapaLogica;

namespace Banco.CapaPresentacion
{
    public partial class AdminPreguntas : System.Web.UI.Page
    {
        protected HiddenField hfPregunta, hfRespuesta;
        protected TextBox txtPregunta, txtRespuesta;
        protected CheckBox chkCorrecta;
        protected Label lblMensaje, lblRespuesta;
        protected GridView gvPreguntas, gvRespuestas;
        protected Panel pnlRespuestas;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["idUsuario"] == null) { Response.Redirect("../Login.aspx"); return; }
            if (Convert.ToString(Session["rol"]) != "Administrador") { Response.Redirect("Inicio.aspx"); return; }
            if (!IsPostBack) CargarPreguntas();
        }

        // ---------- PREGUNTAS ----------
        void CargarPreguntas()
        {
            gvPreguntas.DataSource = PreguntaLogica.Listar();
            gvPreguntas.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (txtPregunta.Text.Trim() == "") { lblMensaje.Text = "Escriba la pregunta."; return; }
            PreguntaLogica.Agregar(txtPregunta.Text.Trim());
            lblMensaje.Text = "Agregada. Dele Editar para ponerle respuestas.";
            txtPregunta.Text = "";
            hfPregunta.Value = "";
            pnlRespuestas.Visible = false;
            CargarPreguntas();
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            if (hfPregunta.Value == "" || txtPregunta.Text.Trim() == "") { lblMensaje.Text = "Elija una pregunta con Editar."; return; }
            PreguntaLogica.Modificar(Convert.ToInt32(hfPregunta.Value), txtPregunta.Text.Trim());
            lblMensaje.Text = "Modificada.";
            CargarPreguntas();
        }

        protected void gvPreguntas_Selected(object sender, EventArgs e)
        {
            hfPregunta.Value = gvPreguntas.SelectedDataKey.Value.ToString();
            txtPregunta.Text = Server.HtmlDecode(gvPreguntas.SelectedRow.Cells[1].Text);
            pnlRespuestas.Visible = true;
            CargarRespuestas();
        }

        protected void gvPreguntas_Deleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                PreguntaLogica.Eliminar(Convert.ToInt32(gvPreguntas.DataKeys[e.RowIndex].Value));
                lblMensaje.Text = "Borrada.";
                txtPregunta.Text = "";
                hfPregunta.Value = "";
                pnlRespuestas.Visible = false;
                CargarPreguntas();
            }
            catch (Exception) { lblMensaje.Text = "No se puede borrar: ya se usó en un examen."; }
        }

        // ---------- RESPUESTAS ----------
        void CargarRespuestas()
        {
            gvRespuestas.DataSource = PreguntaLogica.Respuestas(Convert.ToInt32(hfPregunta.Value));
            gvRespuestas.DataBind();
            txtRespuesta.Text = "";
            hfRespuesta.Value = "";
            chkCorrecta.Checked = false;
        }

        protected void btnAgregarR_Click(object sender, EventArgs e)
        {
            if (txtRespuesta.Text.Trim() == "") { lblRespuesta.Text = "Escriba la respuesta."; return; }
            PreguntaLogica.AgregarRespuesta(txtRespuesta.Text.Trim(), Convert.ToInt32(hfPregunta.Value), chkCorrecta.Checked);
            lblRespuesta.Text = "Agregada.";
            CargarRespuestas();
        }

        protected void btnModificarR_Click(object sender, EventArgs e)
        {
            if (hfRespuesta.Value == "" || txtRespuesta.Text.Trim() == "") { lblRespuesta.Text = "Elija una respuesta con Editar."; return; }
            PreguntaLogica.ModificarRespuesta(Convert.ToInt32(hfRespuesta.Value), txtRespuesta.Text.Trim(),
                Convert.ToInt32(hfPregunta.Value), chkCorrecta.Checked);
            lblRespuesta.Text = "Modificada.";
            CargarRespuestas();
        }

        protected void gvRespuestas_Selected(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(gvRespuestas.SelectedDataKey.Value);
            foreach (DataRow f in PreguntaLogica.Respuestas(Convert.ToInt32(hfPregunta.Value)).Rows)
            {
                if (Convert.ToInt32(f["idRespuesta"]) == id)
                {
                    hfRespuesta.Value = id.ToString();
                    txtRespuesta.Text = f["DescripcionRespuesta"].ToString();
                    chkCorrecta.Checked = Convert.ToBoolean(f["correcta"]);
                }
            }
        }

        protected void gvRespuestas_Deleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                PreguntaLogica.EliminarRespuesta(Convert.ToInt32(gvRespuestas.DataKeys[e.RowIndex].Value));
                lblRespuesta.Text = "Borrada.";
                CargarRespuestas();
            }
            catch (Exception) { lblRespuesta.Text = "No se puede borrar: ya se usó en un examen."; }
        }
    }
}