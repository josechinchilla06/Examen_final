using System;
using System.Data;
using System.Security.Cryptography;
using System.Text;
using Banco.CapaDatos;

namespace Banco.CapaLogica
{
    public static class Seguridad
    {
        public static string Hash(string s)
        {
            using (var h = SHA256.Create())
            {
                var b = h.ComputeHash(Encoding.UTF8.GetBytes(s));
                var x = new StringBuilder();
                foreach (byte z in b) x.Append(z.ToString("x2"));
                return x.ToString();
            }
        }

        public static DataTable Login(string correo, string clave)
        {
            return AccesoDatos.Tabla("sp_Usuario_Login",
                AccesoDatos.P("@correo", correo),
                AccesoDatos.P("@claveHash", Hash(clave)));
        }

        public static void Registrar(string nombre, string correo, string clave)
        {
            AccesoDatos.Ejecutar("sp_Usuario_Registrar",
                AccesoDatos.P("@nombre", nombre),
                AccesoDatos.P("@correo", correo),
                AccesoDatos.P("@claveHash", Hash(clave)));
        }

        public static decimal CalcularNota(int aciertos, int total)
        {
            if (total <= 0) return 0;
            return Math.Round((decimal)aciertos * 100m / total, 2);
        }
    }
}