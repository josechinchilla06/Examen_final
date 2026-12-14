using System.Data;
using Banco.CapaDatos;

namespace Banco.CapaLogica
{
    public class Persona_Logica
    {
        public static DataTable Listar()
        {
            return AccesoDatos.Tabla("sp_Persona_Listar");
        }

        public static DataTable Tipos()
        {
            return AccesoDatos.Tabla("sp_Tipo_Listar");
        }

        public static DataTable Buscar(int id)
        {
            return AccesoDatos.Tabla("sp_Persona_ObtenerPorId", AccesoDatos.P("@idPersona", id));
        }

        public static void Agregar(string nombre, string telefono, int idTipo)
        {
            AccesoDatos.Ejecutar("sp_Persona_Insertar",
                AccesoDatos.P("@nombre", nombre),
                AccesoDatos.P("@telefono", telefono),
                AccesoDatos.P("@idTipo", idTipo));
        }

        public static void Modificar(int id, string nombre, string telefono, int idTipo)
        {
            AccesoDatos.Ejecutar("sp_Persona_Actualizar",
                AccesoDatos.P("@idPersona", id),
                AccesoDatos.P("@nombre", nombre),
                AccesoDatos.P("@telefono", telefono),
                AccesoDatos.P("@idTipo", idTipo));
        }

        public static void Eliminar(int id)
        {
            AccesoDatos.Ejecutar("sp_Persona_Eliminar", AccesoDatos.P("@idPersona", id));
        }
    }
}
