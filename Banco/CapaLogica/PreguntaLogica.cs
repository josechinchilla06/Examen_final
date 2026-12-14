using System.Data;
using Banco.CapaDatos;

namespace Banco.CapaLogica
{
    public static class PreguntaLogica
    {
        // PREGUNTAS
        public static DataTable Listar()
        {
            return AccesoDatos.Tabla("Preguntas");
        }

        public static void Agregar(string texto)
        {
            AccesoDatos.Ejecutar("sp_Pregunta_Insertar", AccesoDatos.P("@Descripcion", texto));
        }

        public static void Modificar(int id, string texto)
        {
            AccesoDatos.Ejecutar("sp_Pregunta_Actualizar",
                AccesoDatos.P("@idPregunta", id), AccesoDatos.P("@Descripcion", texto));
        }

        public static void Eliminar(int id)
        {
            AccesoDatos.Ejecutar("sp_Pregunta_Eliminar", AccesoDatos.P("@idPregunta", id));
        }

        // RESPUESTAS
        public static DataTable Respuestas(int idPregunta)
        {
            return AccesoDatos.Tabla("Respuestas", AccesoDatos.P("@codigopregunta", idPregunta));
        }

        public static void AgregarRespuesta(string texto, int idPregunta, bool correcta)
        {
            AccesoDatos.Ejecutar("sp_Respuesta_Insertar",
                AccesoDatos.P("@Descripcion", texto),
                AccesoDatos.P("@idPregunta", idPregunta),
                AccesoDatos.P("@correcta", correcta));
        }

        public static void ModificarRespuesta(int id, string texto, int idPregunta, bool correcta)
        {
            AccesoDatos.Ejecutar("sp_Respuesta_Actualizar",
                AccesoDatos.P("@idRespuesta", id),
                AccesoDatos.P("@Descripcion", texto),
                AccesoDatos.P("@idPregunta", idPregunta),
                AccesoDatos.P("@correcta", correcta));
        }

        public static void EliminarRespuesta(int id)
        {
            AccesoDatos.Ejecutar("sp_Respuesta_Eliminar", AccesoDatos.P("@idRespuesta", id));
        }
    }
}