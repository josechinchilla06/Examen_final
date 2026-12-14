
create database Examen
go

use Examen
go



-- ---------- Crear Tablas ---------- --

-- Tipos de persona (si es un estudiante, profesor o administrativo)
create table Tipo
(
    idTipo int identity(1,1) primary key,
    descripcion varchar(20) not null unique
)
go

-- Datos personales
create table Persona
(
    idPersona int identity(1,1) primary key,
    nombre varchar(100) not null,
    telefono varchar(20) null,
    idTipo int not null foreign key references Tipo(idTipo)
)
go

-- Roles (si es administrador, usuario o empleado)
create table Roles
(
    idRol int identity(1,1) primary key,
    Descripcion varchar(50) not null unique
)
go

-- Usuarios con acceso al sistema (clave guardada con hash)
create table Usuario
(
    idUsuario int identity(1,1) primary key,
    correo varchar(100) not null unique,
    clave varchar(256) not null,
    idRol int not null foreign key references Roles(idRol),
    idPersona int not null foreign key references Persona(idPersona)
)
go

-- Preguntas del examen
create table Pregunta
(
    idPregunta int identity(1,1) primary key,
    Descripcion varchar(300) not null
)
go

-- Respuestas de preguntas (como es con bit: 1 es correcta y 0 es incorrecta)
create table Respuesta
(
    idRespuesta int identity(1,1) primary key,
    Descripcion varchar(250) not null,
    idPregunta int not null foreign key references Pregunta(idPregunta),
    correcta bit not null default 0
)
go

-- Cabecera del intento de examen (quién lo hizo, cuándo, nota de 0 a 100 y estado)
create table Examen
(
    idExamen int identity(100,1) primary key,
    idUsuario int not null foreign key references Usuario(idUsuario),
    fechaInicio datetime not null default getdate(),
    fechaFin datetime null,
    nota decimal(5,2) null check (nota >= 0 and nota <= 100),
    estado varchar(20) not null default 'En Progreso'
)
go

-- Detalle del examen (dice qué respondió el usuario en cada pregunta)
create table ExamenDetalle
(
    idDetalle int identity(1,1) primary key,
    idExamen int not null foreign key references Examen(idExamen),
    idPregunta int not null foreign key references Pregunta(idPregunta),
    idRespuesta int not null foreign key references Respuesta(idRespuesta)
)
go



-- ---------- Datos iniciales para el sistema ---------- --

-- Insertar tipos de persona
insert into Tipo (descripcion) values ('Estudiante')
insert into Tipo (descripcion) values ('Profesor')
insert into Tipo (descripcion) values ('Administrativo')
go

-- Insertar roles
insert into Roles (Descripcion) values ('Administrador')
insert into Roles (Descripcion) values ('Usuario')
insert into Roles (Descripcion) values ('Empleado')
go

-- Insertar personas de prueba
insert into Persona (nombre, telefono, idTipo) values ('Genesis Ruiz', '8888-1111', 1)
insert into Persona (nombre, telefono, idTipo) values ('Jimena Zuniga', '8888-2222', 2)
insert into Persona (nombre, telefono, idTipo) values ('Jose Chinchilla', '8888-3333', 3)
go

-- Insertar usuarios de prueba
insert into Usuario (correo, clave, idRol, idPersona)
values ('genesis@uh.com', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 1, 1)

insert into Usuario (correo, clave, idRol, idPersona)
values ('jimena@uh.com', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 2, 2)

insert into Usuario (correo, clave, idRol, idPersona)
values ('jose@uh.com', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 3, 3)
go



-- ---------- Preguntas y sus respuestas ---------- --

-- Las 20 preguntas
insert into Pregunta (Descripcion) values ('La suma de 2 + 2 es:') -- 1
insert into Pregunta (Descripcion) values ('La resta de 10 - 3 es:') -- 2
insert into Pregunta (Descripcion) values ('¿Cuánto es 5 x 4?') -- 3
insert into Pregunta (Descripcion) values ('La mitad de 50 es:') -- 4
insert into Pregunta (Descripcion) values ('¿El número 15 es mayor que 20?') -- 5
insert into Pregunta (Descripcion) values ('¿Qué significa la sigla "PC"?') -- 6
insert into Pregunta (Descripcion) values ('¿Cuál de estos dispositivos sirve para mover el puntero en pantalla?') -- 7
insert into Pregunta (Descripcion) values ('¿HTML se utiliza para estructurar páginas web?') -- 8
insert into Pregunta (Descripcion) values ('¿Cuál de estos es un navegador web?') -- 9
insert into Pregunta (Descripcion) values ('¿Qué tecla se usa normalmente para borrar texto hacia la izquierda?') -- 10
insert into Pregunta (Descripcion) values ('En programación, ¿qué tipo de dato guarda texto?') -- 11
insert into Pregunta (Descripcion) values ('¿Un tipo de dato bit o booleano solo tiene dos estados (Verdadero o Falso)?') -- 12
insert into Pregunta (Descripcion) values ('En SQL, ¿qué comando se usa para consultar o leer datos de una tabla?') -- 13
insert into Pregunta (Descripcion) values ('¿Para qué sirve una contraseña (clave) al iniciar sesión?') -- 14
insert into Pregunta (Descripcion) values ('¿CSS se encarga de los colores, tamaños y diseño visual de una página web?') -- 15
insert into Pregunta (Descripcion) values ('¿Cuántos días tiene una semana?') -- 16
insert into Pregunta (Descripcion) values ('¿La capital de Costa Rica es San José?') -- 17
insert into Pregunta (Descripcion) values ('¿Cuál es el planeta más cercano al Sol?') -- 18
insert into Pregunta (Descripcion) values ('¿Un año normal tiene 365 días?') -- 19
insert into Pregunta (Descripcion) values ('¿De qué color es el cielo despejado durante el día?') -- 20
go


-- Respuestas de la pregunta 1
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Respuesta es 1', 1, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Respuesta es 2', 1, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Respuesta es 3', 1, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Respuesta es 4', 1, 1)

-- Respuestas de la pregunta 2
insert into Respuesta (Descripcion, idPregunta, correcta) values ('5', 2, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('7', 2, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('8', 2, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('6', 2, 0)

-- Respuestas de la pregunta 3
insert into Respuesta (Descripcion, idPregunta, correcta) values ('12', 3, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('20', 3, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('21', 3, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('9', 3, 0)

-- Respuestas de la pregunta 4
insert into Respuesta (Descripcion, idPregunta, correcta) values ('15', 4, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('30', 4, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('25', 4, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('10', 4, 0)

-- Respuestas de la pregunta 5
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verdadero', 5, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Falso', 5, 1)

-- Respuestas de la pregunta 6
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Página Central', 6, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Computadora Personal', 6, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Programa Corto', 6, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Procesador Común', 6, 0)

-- Respuestas de la pregunta 7
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Teclado', 7, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Monitor', 7, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Ratón (Mouse)', 7, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Impresora', 7, 0)

-- Respuestas de la pregunta 8
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verdadero', 8, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Falso', 8, 0)

-- Respuestas de la pregunta 9
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Excel', 9, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Google Chrome', 9, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Word', 9, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('PowerPoint', 9, 0)

-- Respuestas de la pregunta 10
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Enter', 10, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Backspace', 10, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Shift', 10, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Tab', 10, 0)

-- Respuestas de la pregunta 11
insert into Respuesta (Descripcion, idPregunta, correcta) values ('int', 11, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('string', 11, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('bool', 11, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('float', 11, 0)

-- Respuestas de la pregunta 12
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verdadero', 12, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Falso', 12, 0)

-- Respuestas de la pregunta 13
insert into Respuesta (Descripcion, idPregunta, correcta) values ('DELETE', 13, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('SELECT', 13, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('DROP', 13, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('INSERT', 13, 0)

-- Respuestas de la pregunta 14
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Para proteger el acceso del usuario', 14, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Para cambiar el color de la página', 14, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Para borrar la base de datos', 14, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Para apagar el servidor', 14, 0)

-- Respuestas de la pregunta 15
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verdadero', 15, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Falso', 15, 0)

-- Respuestas de la pregunta 16
insert into Respuesta (Descripcion, idPregunta, correcta) values ('5', 16, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('6', 16, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('7', 16, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('8', 16, 0)

-- Respuestas de la pregunta 17
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verdadero', 17, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Falso', 17, 0)

-- Respuestas de la pregunta 18
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Tierra', 18, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Marte', 18, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Mercurio', 18, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Júpiter', 18, 0)

-- Respuestas de la pregunta 19
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verdadero', 19, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Falso', 19, 0)

-- Respuestas de la pregunta 20
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Verde', 20, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Azul', 20, 1)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Rojo', 20, 0)
insert into Respuesta (Descripcion, idPregunta, correcta) values ('Negro', 20, 0)
go



-- ---------- Procedimientos almacenados ---------- --

-- Listar todas las preguntas
create procedure Preguntas
as
begin
    select idPregunta, Descripcion from Pregunta
end
go

-- Listar las respuestas de una pregunta específica (alias "p"= pregunta y "r"= respuesta)
create procedure Respuestas
    @codigopregunta int = 0
as
begin
    select p.idPregunta, p.Descripcion, r.idRespuesta, r.Descripcion as DescripcionRespuesta, r.correcta
    from Pregunta p
    inner join Respuesta r on p.idPregunta = r.idPregunta
    where p.idPregunta = @codigopregunta
end
go



-- ---------- Roles CRUD ---------- --

-- Listar todos los roles
create procedure sp_Roles_Listar
as
begin
    select idRol, Descripcion from Roles
end
go

-- Buscar un rol por su id
create procedure sp_Roles_ObtenerPorId
    @idRol int
as
begin
    select idRol, Descripcion from Roles where idRol = @idRol
end
go

-- Insertar un nuevo rol
create procedure sp_Roles_Insertar
    @Descripcion varchar(50)
as
begin
    insert into Roles (Descripcion) values (@Descripcion)
end
go

-- Actualizar un rol existente
create procedure sp_Roles_Actualizar
    @idRol int,
    @Descripcion varchar(50)
as
begin
    update Roles set Descripcion = @Descripcion where idRol = @idRol
end
go

-- Eliminar un rol (impide borrar un rol si un usuario lo está usando)
create procedure sp_Roles_Eliminar
    @idRol int
as
begin
    delete from Roles where idRol = @idRol
end
go



-- ---------- Tipos CRUD ---------- --

-- Listar todos los tipos
create procedure sp_Tipo_Listar
as
begin
    select idTipo, descripcion from Tipo
end
go

-- Buscar un tipo por su id
create procedure sp_Tipo_ObtenerPorId
    @idTipo int
as
begin
    select idTipo, descripcion from Tipo where idTipo = @idTipo
end
go

-- Insertar un nuevo tipo
create procedure sp_Tipo_Insertar
    @descripcion varchar(30)
as
begin
    insert into Tipo (descripcion) values (@descripcion)
end
go

-- Actualizar un tipo existente
create procedure sp_Tipo_Actualizar
    @idTipo int,
    @descripcion varchar(30)
as
begin
    update Tipo set descripcion = @descripcion where idTipo = @idTipo
end
go

-- Eliminar un tipo (impide borrar un tipo si una persona lo está usando)
create procedure sp_Tipo_Eliminar
    @idTipo int
as
begin
    delete from Tipo where idTipo = @idTipo
end
go



-- ---------- Persona CRUD ---------- --

-- Listar todas las personas con su tipo
create procedure sp_Persona_Listar
as
begin
    select p.idPersona, p.nombre, p.telefono, p.idTipo, t.descripcion as tipoDescripcion
    from Persona p
    inner join Tipo t on p.idTipo = t.idTipo
end
go

-- Buscar una persona por su id
create procedure sp_Persona_ObtenerPorId
    @idPersona int
as
begin
    select idPersona, nombre, telefono, idTipo from Persona where idPersona = @idPersona
end
go

-- Insertar una nueva persona
create procedure sp_Persona_Insertar
    @nombre varchar(100),
    @telefono varchar(20),
    @idTipo int
as
begin
    insert into Persona (nombre, telefono, idTipo) values (@nombre, @telefono, @idTipo)
end
go

-- Actualizar una persona existente
create procedure sp_Persona_Actualizar
    @idPersona int,
    @nombre varchar(100),
    @telefono varchar(20),
    @idTipo int
as
begin
    update Persona
    set nombre = @nombre, telefono = @telefono, idTipo = @idTipo
    where idPersona = @idPersona
end
go

-- Eliminar una persona
create procedure sp_Persona_Eliminar
    @idPersona int
as
begin
    delete from Persona where idPersona = @idPersona
end
go



-- ---------- Usuario y login CRUD ---------- --

-- Validar inicio de sesión con correo y clave encriptada
create procedure sp_Usuario_Login
    @correo varchar(100),
    @claveHash varchar(256)
as
begin
    select u.idUsuario, u.correo, u.idRol, r.Descripcion as rolDescripcion,
           u.idPersona, p.nombre as nombrePersona
    from Usuario u
    inner join Roles r on u.idRol = r.idRol
    inner join Persona p on u.idPersona = p.idPersona
    where u.correo = @correo and u.clave = @claveHash
end
go

-- Listar todos los usuarios
create procedure sp_Usuario_Listar
as
begin
    select u.idUsuario, u.correo, u.idRol, r.Descripcion as rolDescripcion,
           u.idPersona, p.nombre as nombrePersona
    from Usuario u
    inner join Roles r on u.idRol = r.idRol
    inner join Persona p on u.idPersona = p.idPersona
end
go

-- Buscar un usuario por su id
create procedure sp_Usuario_ObtenerPorId
    @idUsuario int
as
begin
    select idUsuario, correo, idRol, idPersona from Usuario where idUsuario = @idUsuario
end
go

-- Insertar un nuevo usuario
create procedure sp_Usuario_Insertar
    @correo varchar(100),
    @claveHash varchar(256),
    @idRol int,
    @idPersona int
as
begin
    insert into Usuario (correo, clave, idRol, idPersona)
    values (@correo, @claveHash, @idRol, @idPersona)
end
go

-- Actualizar un usuario (si claveHash viene vacío, mantiene la clave actual)
create procedure sp_Usuario_Actualizar
    @idUsuario int,
    @correo varchar(100),
    @claveHash varchar(256),
    @idRol int,
    @idPersona int
as
begin
    if @claveHash <> ''
    begin
        update Usuario
        set correo = @correo, clave = @claveHash, idRol = @idRol, idPersona = @idPersona
        where idUsuario = @idUsuario
    end
    else
    begin
        update Usuario
        set correo = @correo, idRol = @idRol, idPersona = @idPersona
        where idUsuario = @idUsuario
    end
end
go

-- Eliminar un usuario
create procedure sp_Usuario_Eliminar
    @idUsuario int
as
begin
    delete from Usuario where idUsuario = @idUsuario
end
go



-- ---------- Pregunta y respuesta CRUD ---------- --

-- Insertar una nueva pregunta y devolver su id
create procedure sp_Pregunta_Insertar
    @Descripcion varchar(300)
as
begin
    insert into Pregunta (Descripcion) values (@Descripcion)
    select @@identity as idPregunta
end
go

-- Actualizar una pregunta
create procedure sp_Pregunta_Actualizar
    @idPregunta int,
    @Descripcion varchar(300)
as
begin
    update Pregunta set Descripcion = @Descripcion where idPregunta = @idPregunta
end
go

-- Eliminar una pregunta y sus respuestas
create procedure sp_Pregunta_Eliminar
    @idPregunta int
as
begin
    delete from Respuesta where idPregunta = @idPregunta
    delete from Pregunta where idPregunta = @idPregunta
end
go

-- Insertar una respuesta (si es correcta, desmarca las demás de esa pregunta)
create procedure sp_Respuesta_Insertar
    @Descripcion varchar(250),
    @idPregunta int,
    @correcta bit
as
begin
    if @correcta = 1
    begin
        update Respuesta set correcta = 0 where idPregunta = @idPregunta
    end

    insert into Respuesta (Descripcion, idPregunta, correcta)
    values (@Descripcion, @idPregunta, @correcta)
end
go

-- Actualizar una respuesta (si es correcta, desmarca las demás de esa pregunta)
create procedure sp_Respuesta_Actualizar
    @idRespuesta int,
    @Descripcion varchar(250),
    @idPregunta int,
    @correcta bit
as
begin
    if @correcta = 1
    begin
        update Respuesta set correcta = 0
        where idPregunta = @idPregunta and idRespuesta <> @idRespuesta
    end

    update Respuesta
    set Descripcion = @Descripcion, correcta = @correcta
    where idRespuesta = @idRespuesta
end
go

-- Eliminar una respuesta
create procedure sp_Respuesta_Eliminar
    @idRespuesta int
as
begin
    delete from Respuesta where idRespuesta = @idRespuesta
end
go



-- ---------- Examen e historial ---------- --

-- Iniciar un nuevo intento de examen y devolver su id
create procedure sp_Examen_Iniciar
    @idUsuario int
as
begin
    insert into Examen (idUsuario, fechaInicio, estado)
    values (@idUsuario, getdate(), 'En Progreso')
    select @@identity as idExamen
end
go

-- Guardar o cambiar la respuesta de una pregunta dentro de un intento abierto
create procedure sp_Examen_GuardarRespuesta
    @idExamen int,
    @idPregunta int,
    @idRespuesta int
as
begin
    if exists (select 1 from Examen where idExamen = @idExamen and estado = 'En Progreso')
    begin
        if exists (select 1 from ExamenDetalle where idExamen = @idExamen and idPregunta = @idPregunta)
        begin
            update ExamenDetalle
            set idRespuesta = @idRespuesta
            where idExamen = @idExamen and idPregunta = @idPregunta
        end
        else
        begin
            insert into ExamenDetalle (idExamen, idPregunta, idRespuesta)
            values (@idExamen, @idPregunta, @idRespuesta)
        end
    end
end
go

-- Obtener las respuestas que el usuario ya marcó en su intento actual
create procedure sp_Examen_ObtenerRespuestasIntento
    @idExamen int
as
begin
    select idDetalle, idExamen, idPregunta, idRespuesta
    from ExamenDetalle
    where idExamen = @idExamen
end
go

-- Guardar la nota final (0 a 100) y cerrar el intento al final del examen
create procedure sp_Examen_Finalizar
    @idExamen int,
    @nota decimal(5,2)
as
begin
    update Examen
    set nota = @nota,
        fechaFin = getdate(),
        estado = 'Finalizado'
    where idExamen = @idExamen and estado = 'En Progreso'
end
go

-- Mostrar el detalle de aciertos y fallos al finalizar el examen
create procedure sp_Examen_DetalleResultado
    @idExamen int
as
begin
    select p.idPregunta,
           p.Descripcion as Pregunta,
           rElegida.Descripcion as RespuestaElegida,
           rElegida.correcta as EsCorrecta,
           rCorrecta.Descripcion as RespuestaCorrecta
    from Pregunta p
    left join ExamenDetalle ed on p.idPregunta = ed.idPregunta and ed.idExamen = @idExamen
    left join Respuesta rElegida on ed.idRespuesta = rElegida.idRespuesta
    left join Respuesta rCorrecta on p.idPregunta = rCorrecta.idPregunta and rCorrecta.correcta = 1
    order by p.idPregunta
end
go

-- Ver historial de exámenes de un usuario específico
create procedure sp_Examen_HistorialPorUsuario
    @idUsuario int
as
begin
    select idExamen, fechaInicio, fechaFin, nota, estado
    from Examen
    where idUsuario = @idUsuario
    order by fechaInicio desc
end
go

-- Ver historial de todos los exámenes (solo para el Administrador)
create procedure sp_Examen_HistorialTodos
as
begin
    select e.idExamen, u.correo, p.nombre as nombrePersona, r.Descripcion as rol,
           e.fechaInicio, e.fechaFin, e.nota, e.estado
    from Examen e
    inner join Usuario u on e.idUsuario = u.idUsuario
    inner join Persona p on u.idPersona = p.idPersona
    inner join Roles r on u.idRol = r.idRol
    order by e.fechaInicio desc
end
go

-- Restricciones adicionales para consistencia del motor
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='UX_ExamenDetalle_IntentoPregunta' AND object_id=OBJECT_ID('ExamenDetalle'))
    CREATE UNIQUE INDEX UX_ExamenDetalle_IntentoPregunta ON ExamenDetalle(idExamen,idPregunta);
GO
create procedure sp_Usuario_Registrar
    @nombre varchar(100),
    @correo varchar(100),
    @claveHash varchar(256)
as
begin
    set xact_abort on
    begin transaction
    insert into Persona (nombre, idTipo)
    values (@nombre, (select idTipo from Tipo where descripcion = 'Estudiante'))

    insert into Usuario (correo, clave, idRol, idPersona)
    values (@correo, @claveHash,
            (select idRol from Roles where Descripcion = 'Usuario'), scope_identity())
    commit
end
go