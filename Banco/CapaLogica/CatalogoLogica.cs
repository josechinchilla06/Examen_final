using System.Data;
using Banco.CapaDatos;

namespace Banco.CapaLogica
{
    public static class CatalogoLogica
    {
        // ROLES
        public static DataTable Roles()
        {
            return AccesoDatos.Tabla("sp_Roles_Listar");
        }

        public static void AgregarRol(string descripcion)
        {
            AccesoDatos.Ejecutar("sp_Roles_Insertar", AccesoDatos.P("@Descripcion", descripcion));
        }

        public static void ModificarRol(int id, string descripcion)
        {
            AccesoDatos.Ejecutar("sp_Roles_Actualizar",
                AccesoDatos.P("@idRol", id), AccesoDatos.P("@Descripcion", descripcion));
        }

        public static void EliminarRol(int id)
        {
            AccesoDatos.Ejecutar("sp_Roles_Eliminar", AccesoDatos.P("@idRol", id));
        }

        // TIPOS
        public static DataTable Tipos()
        {
            return AccesoDatos.Tabla("sp_Tipo_Listar");
        }

        public static void AgregarTipo(string descripcion)
        {
            AccesoDatos.Ejecutar("sp_Tipo_Insertar", AccesoDatos.P("@descripcion", descripcion));
        }

        public static void ModificarTipo(int id, string descripcion)
        {
            AccesoDatos.Ejecutar("sp_Tipo_Actualizar",
                AccesoDatos.P("@idTipo", id), AccesoDatos.P("@descripcion", descripcion));
        }

        public static void EliminarTipo(int id)
        {
            AccesoDatos.Ejecutar("sp_Tipo_Eliminar", AccesoDatos.P("@idTipo", id));
        }
    }
}