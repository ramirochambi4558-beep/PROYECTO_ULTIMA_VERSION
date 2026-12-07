CREATE DATABASE SIRAT_BD_;

USE SIRAT_BD_;

CREATE TABLE ROL (
    ID_Rol INT PRIMARY KEY NOT NULL,
    Nombre_Rol VARCHAR(50) NOT NULL
);

CREATE TABLE PERSONAL (
    ID_Personal INT PRIMARY KEY NOT NULL,
    Nombres VARCHAR(50) NOT NULL,
    ApellidoP VARCHAR(50) NOT NULL,
    ApellidoM VARCHAR(50) NOT NULL,
    CI INT NOT NULL CHECK (CI > 0),
    Correo VARCHAR(70) NOT NULL,
    Telefono int NOT NULL CHECK (Telefono >0),
    Estado VARCHAR(30) NOT NULL DEFAULT 'Activo' CHECK (Estado IN ('Activo', 'Inactivo')),
    ID_Rol INT NOT NULL,
    FOREIGN KEY (ID_Rol) REFERENCES ROL(ID_Rol)
);

CREATE TABLE USUARIO (
    ID_Usuario INT PRIMARY KEY NOT NULL,
    Usuario VARCHAR(50) NOT NULL UNIQUE,
    Contrasena VARCHAR(150) NOT NULL CHECK (LEN(Contrasena) >= 4),
    FOREIGN KEY (ID_Usuario) REFERENCES PERSONAL(ID_Personal)
);

CREATE TABLE ESTADO_CASO (
    ID_Estado INT PRIMARY KEY NOT NULL,
    Nombre_Estado VARCHAR(50) NOT NULL
);

CREATE TABLE CASO (
    ID_Caso INT PRIMARY KEY NOT NULL,
    Numero_Caso VARCHAR(30) NOT NULL UNIQUE,
    Relato VARCHAR(MAX) NOT NULL,
    Fecha_Caso DATE NOT NULL DEFAULT GETDATE(),
    Hora_D TIME NOT NULL,
    Lugar_D VARCHAR(150) NOT NULL,
    ID_Estado INT NOT NULL,
    Departamento VARCHAR(20) NOT NULL DEFAULT 'La Paz' CHECK (Departamento = 'La Paz'),
    FOREIGN KEY (ID_Estado) REFERENCES ESTADO_CASO(ID_Estado)
);

CREATE TABLE DENUNCIANTE (
    ID_Denunciante INT PRIMARY KEY NOT NULL,
    Nombres VARCHAR(50) NOT NULL,
    ApellidoP VARCHAR(50) NOT NULL,
    ApellidoM VARCHAR(50) NOT NULL,
    CI INT NOT NULL CHECK (CI > 0),
    Telefono INT NOT NULL CHECK (Telefono > 0),
    Telefono_Alterno INT DEFAULT 0 CHECK (Telefono_Alterno >= 0),
    Vinculo VARCHAR(50) NOT NULL DEFAULT 'Familiar'
);

CREATE TABLE REPORTA (
    ID_Denunciante INT NOT NULL,
    ID_Caso INT NOT NULL,
    Hora TIME NOT NULL,
    Fecha_de_Reporte DATE NOT NULL DEFAULT GETDATE(),
    PRIMARY KEY (ID_Denunciante, ID_Caso),
    FOREIGN KEY (ID_Denunciante) REFERENCES DENUNCIANTE(ID_Denunciante),
    FOREIGN KEY (ID_Caso) REFERENCES CASO(ID_Caso)
);


CREATE TABLE ENCARGADO (
    ID_Personal INT NOT NULL,
    ID_Caso INT NOT NULL,
    PRIMARY KEY (ID_Personal, ID_Caso),
    FOREIGN KEY (ID_Personal) REFERENCES PERSONAL(ID_Personal),
    FOREIGN KEY (ID_Caso) REFERENCES CASO(ID_Caso)
);

CREATE TABLE DETALLE_CASO (
    ID_Detalle_Caso INT PRIMARY KEY NOT NULL,
    ID_Caso INT NOT NULL,
    Fecha_Detalle DATE NOT NULL DEFAULT GETDATE(),
    Observaciones VARCHAR(MAX) NOT NULL,
    FOREIGN KEY (ID_Caso) REFERENCES CASO(ID_Caso)
);

CREATE TABLE M_DESAPARECIDO (
    ID_Menor INT PRIMARY KEY NOT NULL,
    Nombres VARCHAR(100) NOT NULL,
    ApellidoP VARCHAR(50) NOT NULL,
    ApellidoM VARCHAR(50) NOT NULL,
    CI VARCHAR(20) NOT NULL,
    Fecha_Nacimiento DATE NOT NULL,
    Edad INT NOT NULL CHECK (Edad BETWEEN 0 AND 17),
    Genero VARCHAR(20) NOT NULL CHECK (Genero IN ('Femenino', 'Masculino')),
    Nacionalidad VARCHAR(40) NOT NULL DEFAULT 'Boliviana',
    Ciudad VARCHAR(20) NOT NULL CHECK (Ciudad IN ('La Paz', 'El Alto')),
    Estatura DECIMAL(5,2) NOT NULL CHECK (Estatura > 0),
    Senas_Particulares VARCHAR(255) NOT NULL,
    Fotografia VARCHAR(255) NOT NULL,
    Fecha_Desaparicion DATE NOT NULL DEFAULT GETDATE(),
    Descripcion VARCHAR(MAX) NOT NULL,
    ID_Caso INT,
    FOREIGN KEY (ID_Caso) REFERENCES CASO(ID_Caso)
);

CREATE TABLE DISCAPACIDAD (
    ID_Discapacidad INT PRIMARY KEY NOT NULL,
    Nombre_Discapacidad VARCHAR(70) NOT NULL,
    Descripcion VARCHAR(MAX) DEFAULT 'Sin descripcion'
);

CREATE TABLE DETALLE_DISCAPACIDAD (
    ID_Detalle INT PRIMARY KEY NOT NULL,
    ID_Menor INT NOT NULL,
    ID_Discapacidad INT NOT NULL,
    FOREIGN KEY (ID_Menor) REFERENCES M_DESAPARECIDO(ID_Menor),
    FOREIGN KEY (ID_Discapacidad) REFERENCES DISCAPACIDAD(ID_Discapacidad)
);
select*
from ESTADO_CASO

INSERT INTO ROL VALUES (1, 'ADMINISTRADOR');
INSERT INTO ROL VALUES (2, 'INVESTIGADOR');

INSERT INTO PERSONAL VALUES (1, 'Jhoel', 'Condori', 'Vega', 4512367, 'jhoel.condori@gmail.com',78963254, 'Activo', 2);
INSERT INTO PERSONAL VALUES (2, 'Diana', 'Chura', 'Castillo', 456789, 'diana.chura@gmail.com',65984242, 'Activo', 1);
INSERT INTO PERSONAL VALUES (3, 'Julio', 'Flores', 'Gutierrez', 5123489, 'julio.flores@gmail.com',6598223, 'Activo', 1);
INSERT INTO PERSONAL VALUES (4, 'Dilan', 'Marquez', 'Ramos', 6234571, 'dilan.marquez@gmail.com',74599689, 'Activo', 2);
INSERT INTO PERSONAL VALUES (5, 'Ramiro', 'Chambi', 'Nina', 4789123, 'ramiro.chambi@gmail.com',74004875, 'Activo', 2);
INSERT INTO PERSONAL VALUES (6, 'Rosa', 'Mamani', 'Vargas', 5567890, 'rosa.mamani@gmail.com',73454589, 'Activo', 2);
INSERT INTO PERSONAL VALUES (7, 'Carla', 'Yapura', 'Soliz', 6890123, 'carla.yapura@gmail.com',67898952, 'Inactivo', 2);
INSERT INTO PERSONAL VALUES (8, 'Hugo', 'Pinto', 'Alanoca', 4321987, 'hugo.pinto@gmail.com',65989800, 'Activo', 2);
INSERT INTO PERSONAL VALUES (9, 'Elena', 'Maldonado', 'Cruz', 5987654, 'elena.maldonado@gmail.com',71285845, 'Activo', 2);
INSERT INTO PERSONAL VALUES (10, 'Ricardo', 'Aliaga', 'Tapia', 6123450, 'ricardo.aliaga@gmail.com',78636323, 'Activo', 2);
INSERT INTO PERSONAL VALUES (11, 'Sandra', 'Villarroel', 'Paz', 5345678, 'sandra.villarroel@gmail.com',69369845, 'Activo', 2);
INSERT INTO PERSONAL VALUES (12, 'Omar', 'Gutierrez', 'Lopez', 4876543, 'omar.gutierrez@gmail.com', 75225689, 'Inactivo', 2);

INSERT INTO USUARIO VALUES (1, 'JHOEL', 'jhoel2026');
INSERT INTO USUARIO VALUES (2, 'DIANA', 'diana1596');
INSERT INTO USUARIO VALUES (3, 'JULIO', 'yulios1010');
INSERT INTO USUARIO VALUES (4, 'DILAN', 'dilan5678');
INSERT INTO USUARIO VALUES (5, 'RAMIRO', 'ramiro2001');
INSERT INTO USUARIO VALUES (6, 'ROSA', 'rosa2926');

INSERT INTO ESTADO_CASO VALUES (1, 'En investigacion');
INSERT INTO ESTADO_CASO VALUES (2, 'Encontrado');
INSERT INTO ESTADO_CASO VALUES (3, 'Cerrado');
INSERT INTO ESTADO_CASO VALUES (4, 'Archivado');
INSERT INTO ESTADO_CASO VALUES (5, 'Resuelto');

INSERT INTO CASO VALUES (1, 'CASO-2026-001', 'Camila salio de su colegio por la tarde y no regreso a su casa.', '2026-11-09', '18:30:00', 'Zona Sopocachi, La Paz', 1, 'La Paz');
INSERT INTO CASO VALUES (2, 'CASO-2026-002', 'Diego salio a jugar futbol con sus amigos y no volvio a su casa.', '2026-11-05', '17:00:00', 'Plaza Villarroel, La Paz', 1, 'La Paz');
INSERT INTO CASO VALUES (3, 'CASO-2026-003', 'Valentina salio de una fiesta y ya no contesto el celular.', '2026-11-11', '21:15:00', 'Av. Buenos Aires, La Paz', 1, 'La Paz');
INSERT INTO CASO VALUES (4, 'CASO-2026-004', 'Mateo se separo de su familia en el parque y no lo encontraron.', '2026-11-04', '16:20:00', 'Parque Urbano Central, La Paz', 1, 'La Paz');
INSERT INTO CASO VALUES (5, 'CASO-2026-005', 'Sofia fue a comprar al mercado y no regreso.', '2026-11-08', '19:45:00', 'Zona Obrajes, La Paz', 1, 'La Paz');
INSERT INTO CASO VALUES (6, 'CASO-2026-006', 'Kevin salio del colegio y no llego a su casa.', '2026-11-10', '15:10:00', 'Ceja de El Alto', 1, 'La Paz');
INSERT INTO CASO VALUES (7, 'CASO-2026-007', 'Daniela salio de su casa por la noche y no volvio.', '2026-11-07', '20:00:00', 'Villa Adela, El Alto', 1, 'La Paz');
INSERT INTO CASO VALUES (8, 'CASO-2026-008', 'Brayan salio a la tienda de la esquina y no regreso.', '2026-11-06', '14:40:00', 'Rio Seco, El Alto', 1, 'La Paz');
INSERT INTO CASO VALUES (9, 'CASO-2026-009', 'Lucia salio de su trabajo de medio tiempo y no llego a su casa.', '2026-11-12', '22:05:00', 'Ciudad Satelite, El Alto', 1, 'La Paz');
INSERT INTO CASO VALUES (10, 'CASO-2026-010', 'Andres se perdio en la feria y fue ubicado despues por vecinos.', '2026-11-03', '13:25:00', 'Senkata, El Alto', 2, 'La Paz');
INSERT INTO CASO VALUES (11, 'CASO-2026-011', 'Se reporto un menor extraviado en el mercado y fue entregado a su familia.', '2026-11-13', '10:15:00', 'Zona Sur, La Paz', 3, 'La Paz');
INSERT INTO CASO VALUES (12, 'CASO-2026-012', 'Se reporto un menor que no volvio de la escuela y luego fue encontrado.', '2026-11-14', '11:30:00', 'Mercado Rodriguez, La Paz', 2, 'La Paz');

INSERT INTO DENUNCIANTE VALUES (1, 'Marta', 'Quispe', 'Condori', 3456781, 70123456, 71234567, 'Madre');
INSERT INTO DENUNCIANTE VALUES (2, 'Pedro', 'Mamani', 'Lopez', 3567812, 71234568, 0, 'Padre');
INSERT INTO DENUNCIANTE VALUES (3, 'Julia', 'Apaza', 'Rojas', 3678123, 72345679, 73456780, 'Madre');
INSERT INTO DENUNCIANTE VALUES (4, 'Carlos', 'Condori', 'Ticona', 3789234, 73456781, 0, 'Padre');
INSERT INTO DENUNCIANTE VALUES (5, 'Ana', 'Poma', 'Quispe', 3890345, 74567892, 0, 'Abuela');
INSERT INTO DENUNCIANTE VALUES (6, 'Fabian', 'Calle', 'Mamani', 3901456, 75678903, 76789014, 'Padre');
INSERT INTO DENUNCIANTE VALUES (7, 'Rosario', 'Mamani', 'Choque', 4012567, 76789015, 0, 'Madre');
INSERT INTO DENUNCIANTE VALUES (8, 'Eduardo', 'Yujra', 'Flores', 4123678, 77890126, 0, 'Tio');
INSERT INTO DENUNCIANTE VALUES (9, 'Silvia', 'Chambi', 'Huanca', 4234789, 78901237, 79012348, 'Madre');
INSERT INTO DENUNCIANTE VALUES (10, 'Lidia', 'Villca', 'Apaza', 4345890, 79012349, 0, 'Abuela');
INSERT INTO DENUNCIANTE VALUES (11, 'Ramiro', 'Torrez', 'Nina', 4456901, 60123450, 0, 'Vecino');
INSERT INTO DENUNCIANTE VALUES (12, 'Gloria', 'Limachi', 'Paco', 4567012, 61234561, 0, 'Tia');


INSERT INTO REPORTA VALUES (1, 1, '20:10:00', '2026-11-09');
INSERT INTO REPORTA VALUES (2, 2, '19:30:00', '2026-11-05');
INSERT INTO REPORTA VALUES (3, 3, '23:40:00', '2026-11-11');
INSERT INTO REPORTA VALUES (4, 4, '18:15:00', '2026-11-04');
INSERT INTO REPORTA VALUES (5, 5, '21:00:00', '2026-11-08');
INSERT INTO REPORTA VALUES (6, 6, '17:25:00', '2026-11-10');
INSERT INTO REPORTA VALUES (7, 7, '22:30:00', '2026-11-07');
INSERT INTO REPORTA VALUES (8, 8, '16:45:00', '2026-11-06');
INSERT INTO REPORTA VALUES (9, 9, '23:55:00', '2026-11-12');
INSERT INTO REPORTA VALUES (10, 10, '15:00:00', '2026-11-03');
INSERT INTO REPORTA VALUES (11, 11, '11:20:00', '2026-11-13');
INSERT INTO REPORTA VALUES (12, 12, '12:40:00', '2026-11-14');

INSERT INTO ENCARGADO VALUES (2, 1);
INSERT INTO ENCARGADO VALUES (1, 2);
INSERT INTO ENCARGADO VALUES (4, 3);
INSERT INTO ENCARGADO VALUES (9, 4);
INSERT INTO ENCARGADO VALUES (6, 5);
INSERT INTO ENCARGADO VALUES (2, 6);
INSERT INTO ENCARGADO VALUES (9, 7);
INSERT INTO ENCARGADO VALUES (1, 8);
INSERT INTO ENCARGADO VALUES (4, 9);
INSERT INTO ENCARGADO VALUES (6, 10);
INSERT INTO ENCARGADO VALUES (3, 11);
INSERT INTO ENCARGADO VALUES (8, 12);

INSERT INTO DETALLE_CASO VALUES (1, 1, '2026-11-10', 'Se hablo con la direccion del colegio y se pidio el registro de salida.');
INSERT INTO DETALLE_CASO VALUES (2, 2, '2026-11-06', 'Se entrevisto a los amigos con los que jugaba futbol.');
INSERT INTO DETALLE_CASO VALUES (3, 3, '2026-11-12', 'Se pidieron los datos de los invitados a la fiesta.');
INSERT INTO DETALLE_CASO VALUES (4, 4, '2026-11-05', 'Se reviso la zona del parque con ayuda de la familia.');
INSERT INTO DETALLE_CASO VALUES (5, 5, '2026-11-09', 'Se pregunto a los comerciantes del mercado si la vieron.');
INSERT INTO DETALLE_CASO VALUES (6, 6, '2026-11-11', 'Se hablo con los profesores y companeros de curso.');
INSERT INTO DETALLE_CASO VALUES (7, 7, '2026-11-08', 'Se visito el domicilio y se tomo declaracion a la familia.');
INSERT INTO DETALLE_CASO VALUES (8, 8, '2026-11-07', 'Se pregunto a los vecinos de la zona por el menor.');
INSERT INTO DETALLE_CASO VALUES (9, 9, '2026-11-13', 'Se hablo con el encargado del lugar de trabajo.');
INSERT INTO DETALLE_CASO VALUES (10, 10, '2026-11-04', 'El menor fue ubicado por vecinos y entregado a su familia.');
INSERT INTO DETALLE_CASO VALUES (11, 11, '2026-11-14', 'Se verifico que el menor ya estaba con su familia.');
INSERT INTO DETALLE_CASO VALUES (12, 12, '2026-11-15', 'Se cerro el seguimiento porque el menor fue encontrado.');

INSERT INTO M_DESAPARECIDO VALUES (1, 'Camila', 'Rojas', 'Quispe', '8123451', '2010-04-12', 16, 'Femenino', 'Boliviana', 'La Paz', 1.58, 'Lunar pequeno en la mejilla izquierda', 'camila_rojas.jpg', '2026-11-09', 'Cabello largo y negro, ultima vez vista con uniforme del colegio.', 1);
INSERT INTO M_DESAPARECIDO VALUES (2, 'Diego', 'Mamani', 'Flores', '8123452', '2012-02-20', 14, 'Masculino', 'Boliviana', 'La Paz', 1.52, 'Cicatriz en la rodilla derecha', 'diego_mamani.jpg', '2026-11-05', 'Cabello corto, polera roja y zapatillas blancas.', 2);
INSERT INTO M_DESAPARECIDO VALUES (3, 'Valentina', 'Choque', 'Apaza', '8123453', '2009-06-30', 17, 'Femenino', 'Boliviana', 'La Paz', 1.62, 'Tatuaje pequeno en la muneca', 'valentina_choque.jpg', '2026-11-11', 'Cabello castano, chamarra negra y jeans.', 3);
INSERT INTO M_DESAPARECIDO VALUES (4, 'Mateo', 'Condori', 'Huanca', '8123454', '2014-01-18', 12, 'Masculino', 'Boliviana', 'La Paz', 1.4, 'Ninguna', 'mateo_condori.jpg', '2026-11-04', 'Cabello negro, buzo azul y mochila verde.', 4);
INSERT INTO M_DESAPARECIDO VALUES (5, 'Sofia', 'Limachi', 'Poma', '8123455', '2011-08-05', 15, 'Femenino', 'Boliviana', 'La Paz', 1.55, 'Usa lentes y tiene aretes pequenos', 'sofia_limachi.jpg', '2026-11-08', 'Cabello ondulado, polera blanca y falda azul.', 5);
INSERT INTO M_DESAPARECIDO VALUES (6, 'Kevin', 'Ticona', 'Calle', '8123456', '2013-03-09', 13, 'Masculino', 'Boliviana', 'El Alto', 1.48, 'Cicatriz en la ceja izquierda', 'kevin_ticona.jpg', '2026-11-10', 'Cabello corto, uniforme del colegio y mochila negra.', 6);
INSERT INTO M_DESAPARECIDO VALUES (7, 'Daniela', 'Apaza', 'Mamani', '8123457', '2010-09-22', 16, 'Femenino', 'Boliviana', 'El Alto', 1.6, 'Lunar en el cuello', 'daniela_apaza.jpg', '2026-11-07', 'Cabello largo con trenza, chamarra gris.', 7);
INSERT INTO M_DESAPARECIDO VALUES (8, 'Brayan', 'Quispe', 'Yujra', '8123458', '2015-05-14', 11, 'Masculino', 'Boliviana', 'El Alto', 1.38, 'Mancha de nacimiento en el brazo', 'brayan_quispe.jpg', '2026-11-06', 'Cabello negro, polera amarilla y pantalon corto.', 8);
INSERT INTO M_DESAPARECIDO VALUES (9, 'Lucia', 'Huanca', 'Chambi', '8123459', '2009-10-02', 17, 'Femenino', 'Boliviana', 'El Alto', 1.64, 'Cicatriz pequena en la barbilla', 'lucia_huanca.jpg', '2026-11-12', 'Cabello castano claro, chamarra roja y jeans.', 9);
INSERT INTO M_DESAPARECIDO VALUES (10, 'Andres', 'Paco', 'Villca', '8123460', '2018-07-27', 8, 'Masculino', 'Boliviana', 'El Alto', 1.25, 'Le falta un diente delantero', 'andres_paco.jpg', '2026-11-03', 'Cabello negro, polera verde y zapatos negros.', 10);
INSERT INTO M_DESAPARECIDO VALUES (11, 'Joel', 'Mendoza', 'Cruz', '8123461', '2016-03-15', 10, 'Masculino', 'Boliviana', 'La Paz', 1.3, 'Ninguna', 'joel_mendoza.jpg', '2026-11-13', 'Cabello castano, chompa azul y mochila roja.', 11);
INSERT INTO M_DESAPARECIDO VALUES (12, 'Mariana', 'Flores', 'Limachi', '8123462', '2012-05-10', 14, 'Femenino', 'Boliviana', 'La Paz', 1.5, 'Lunar pequeno en la frente', 'mariana_flores.jpg', '2026-11-14', 'Cabello negro con cola, uniforme del colegio.', 12);

INSERT INTO DISCAPACIDAD VALUES (1, 'Discapacidad visual', 'Dificultad para ver aunque use lentes.');
INSERT INTO DISCAPACIDAD VALUES (2, 'Discapacidad auditiva', 'Dificultad para escuchar sonidos.');
INSERT INTO DISCAPACIDAD VALUES (3, 'Discapacidad motriz', 'Dificultad para caminar o mover el cuerpo.');
INSERT INTO DISCAPACIDAD VALUES (4, 'Discapacidad intelectual', 'Dificultad para aprender y entender.');
INSERT INTO DISCAPACIDAD VALUES (5, 'Discapacidad psicosocial', 'Dificultad en el comportamiento y las emociones.');
INSERT INTO DISCAPACIDAD VALUES (6, 'Discapacidad multiple', 'Tiene mas de una discapacidad al mismo tiempo.');
INSERT INTO DISCAPACIDAD VALUES (7, 'Discapacidad del habla', 'Dificultad para hablar con claridad.');
INSERT INTO DISCAPACIDAD VALUES (8, 'Autismo', 'Dificultad para comunicarse con otras personas.');
INSERT INTO DISCAPACIDAD VALUES (9, 'Sindrome de Down', 'Condicion genetica que afecta el aprendizaje.');
INSERT INTO DISCAPACIDAD VALUES (10, 'Epilepsia', 'Presenta convulsiones en algunos momentos.');
INSERT INTO DISCAPACIDAD VALUES (11, 'Paralisis cerebral', 'Afecta el movimiento y el equilibrio.');
INSERT INTO DISCAPACIDAD VALUES (12, 'Baja vision', 'Ve poco con ambos ojos.');

INSERT INTO DETALLE_DISCAPACIDAD VALUES (1, 1, 2);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (2, 2, 3);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (3, 3, 1);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (4, 4, 4);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (5, 5, 5);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (6, 6, 6);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (7, 7, 7);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (8, 8, 8);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (9, 9, 9);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (10, 10, 10);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (11, 2, 11);
INSERT INTO DETALLE_DISCAPACIDAD VALUES (12, 5, 12);

SELECT PERSONAL.ID_Personal, PERSONAL.Nombres + ' ' + PERSONAL.ApellidoP AS Personal, ROL.Nombre_Rol AS Rol, PERSONAL.Estado
FROM PERSONAL
INNER JOIN ROL ON PERSONAL.ID_Rol = ROL.ID_Rol;

SELECT USUARIO.Usuario, PERSONAL.Nombres, PERSONAL.ApellidoP, PERSONAL.Correo
FROM USUARIO
INNER JOIN PERSONAL ON USUARIO.ID_Usuario = PERSONAL.ID_Personal;

SELECT CASO.Numero_Caso, CASO.Fecha_Caso, CASO.Lugar_D, ESTADO_CASO.Nombre_Estado AS Estado
FROM CASO
INNER JOIN ESTADO_CASO ON CASO.ID_Estado = ESTADO_CASO.ID_Estado
ORDER BY CASO.Fecha_Caso;

SELECT M_DESAPARECIDO.Nombres + ' ' + M_DESAPARECIDO.ApellidoP + ' ' + M_DESAPARECIDO.ApellidoM AS Menor, M_DESAPARECIDO.Edad, M_DESAPARECIDO.Ciudad, CASO.Numero_Caso, CASO.Lugar_D
FROM M_DESAPARECIDO
INNER JOIN CASO ON M_DESAPARECIDO.ID_Caso = CASO.ID_Caso
ORDER BY M_DESAPARECIDO.Ciudad;

SELECT M_DESAPARECIDO.Nombres, M_DESAPARECIDO.ApellidoP, M_DESAPARECIDO.Edad, CASO.Numero_Caso, CASO.Hora_D
FROM M_DESAPARECIDO
INNER JOIN CASO ON M_DESAPARECIDO.ID_Caso = CASO.ID_Caso
WHERE M_DESAPARECIDO.Ciudad = 'El Alto';

SELECT DENUNCIANTE.Nombres + ' ' + DENUNCIANTE.ApellidoP AS Denunciante, DENUNCIANTE.Vinculo, DENUNCIANTE.Telefono, REPORTA.Fecha_de_Reporte, REPORTA.Hora
FROM REPORTA
INNER JOIN DENUNCIANTE ON REPORTA.ID_Denunciante = DENUNCIANTE.ID_Denunciante;

SELECT CASO.Numero_Caso, CASO.Lugar_D, REPORTA.Fecha_de_Reporte, REPORTA.Hora
FROM REPORTA
INNER JOIN CASO ON REPORTA.ID_Caso = CASO.ID_Caso
ORDER BY REPORTA.Fecha_de_Reporte;

SELECT PERSONAL.Nombres + ' ' + PERSONAL.ApellidoP AS Encargado, PERSONAL.Correo, ENCARGADO.ID_Caso
FROM ENCARGADO
INNER JOIN PERSONAL ON ENCARGADO.ID_Personal = PERSONAL.ID_Personal
ORDER BY ENCARGADO.ID_Caso;

SELECT CASO.Numero_Caso, DETALLE_CASO.Fecha_Detalle, DETALLE_CASO.Observaciones
FROM DETALLE_CASO
INNER JOIN CASO ON DETALLE_CASO.ID_Caso = CASO.ID_Caso
ORDER BY DETALLE_CASO.Fecha_Detalle;

SELECT DETALLE_DISCAPACIDAD.ID_Menor, DISCAPACIDAD.Nombre_Discapacidad, DISCAPACIDAD.Descripcion
FROM DETALLE_DISCAPACIDAD
INNER JOIN DISCAPACIDAD ON DETALLE_DISCAPACIDAD.ID_Discapacidad = DISCAPACIDAD.ID_Discapacidad
ORDER BY DETALLE_DISCAPACIDAD.ID_Menor;
