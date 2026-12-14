# ExamenUH

Proyecto de examen en línea hecho en ASP.NET Web Forms con SQL Server. El usuario inicia sesión, hace un examen de 20 preguntas y al final ve su nota de 0 a 100. También hay un historial y unos mantenimientos para el administrador.

## Cómo correrlo

1. Ejecutar el archivo ExamenDB.sql en SQL Server para crear la base de datos Examen.
2. En el Web.config cambiar el Data Source por el nombre de su servidor.
3. Abrir el proyecto en Visual Studio y correrlo con F5.

Usuarios de prueba, todos con clave 1234:
genesis@uh.com (administrador), jimena@uh.com (usuario) y jose@uh.com (empleado).

## Diagrama de capas

Presentación (las páginas aspx)
|
Lógica (clases con las reglas, como el cifrado de la clave y la nota)
|
Datos (la clase que se conecta a la base)
|
SQL Server (tablas y procedimientos almacenados)

Las páginas no se conectan directo a la base, siempre pasan por la lógica y luego por la capa de datos.

## Decisiones de diseño

1. Dividimos el proyecto en capas para tener cada cosa ordenada y no mezclar el código de las páginas con el de la base.
2. Las claves se guardan cifradas con hash, no en texto normal.
3. Todo se hace con procedimientos almacenados con parámetros, para no armar los SQL con texto.
4. Cada página revisa si hay sesión y qué rol tiene el usuario. El menú también cambia según el rol.
5. Las respuestas del examen se guardan en la base mientras se contesta, así se puede volver con Anterior sin perder lo marcado. La nota se calcula en la capa lógica.

## Declaración de IA

Mi parte del proyecto era el login, la seguridad y el mantenimiento de Personas y Usuarios. Usé una IA (Claude) como ayuda para revisar el proyecto, corregir errores que no dejaban compilar, conectar el proyecto a mi base de datos de SQL Server, hacer la página de Personas y agregar el procedimiento del registro. Después probé yo el login, el registro, el examen con Anterior y Siguiente, la nota, el historial y los mantenimientos. Puedo explicar cómo se cifra la clave, cómo se protegen las páginas con la sesión y el rol, y cómo está dividido el proyecto en capas.

