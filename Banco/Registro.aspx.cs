using System;
using System.Web.UI.WebControls;
using Banco.CapaLogica;

namespace Banco
{
    public partial class Registro : System.Web.UI.Page
    {
        protected TextBox txtNombre, txtCorreo, txtClave;
        protected Label lblMensaje;

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            if (txtNombre.Text.Trim() == "" || txtCorreo.Text.Trim() == "" || txtClave.Text == "")
            {
                lblMensaje.Text = "Complete todos los campos.";
                return;
            }
            try
            {
                Seguridad.Registrar(txtNombre.Text.Trim(), txtCorreo.Text.Trim(), txtClave.Text);
                lblMensaje.Text = "Cuenta creada. Ya puede iniciar sesión.";
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo registrar. ¿El correo ya existe?";
            }
        }
    }
}