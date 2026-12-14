using System.Data;
using Banco.CapaDatos;

namespace Banco.CapaLogica
{
    public static class UsuarioLogica
    {
        public static DataTable Listar()
        {
            return AccesoDatos.Tabla("sp_Usuario_Listar");
        }

        public static DataTable Buscar(int id)
        {
            return AccesoDatos.Tabla("sp_Usuario_ObtenerPorId", AccesoDatos.P("@idUsuario", id));
        }

        public static void Agregar(string correo, string clave, int idRol, int idPersona)
        {
            AccesoDatos.Ejecutar("sp_Usuario_Insertar",
                AccesoDatos.P("@correo", correo),
                AccesoDatos.P("@claveHash", Seguridad.Hash(clave)),
                AccesoDatos.P("@idRol", idRol),
                AccesoDatos.P("@idPersona", idPersona));
        }

        // Si la clave viene vacía, se deja la que tenía
        public static void Modificar(int id, string correo, string clave, int idRol, int idPersona)
        {
            string hash = clave == "" ? "" : Seguridad.Hash(clave);
            AccesoDatos.Ejecutar("sp_Usuario_Actualizar",
                AccesoDatos.P("@idUsuario", id),
                AccesoDatos.P("@correo", correo),
                AccesoDatos.P("@claveHash", hash),
                AccesoDatos.P("@idRol", idRol),
                AccesoDatos.P("@idPersona", idPersona));
        }

        public static void Eliminar(int id)
        {
            AccesoDatos.Ejecutar("sp_Usuario_Eliminar", AccesoDatos.P("@idUsuario", id));
        }
    }
}