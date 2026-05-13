-- ============================================================
-- BASE DE DATOS InkaRoom — Script Consolidado Final
-- Proyecto: Arrendamiento de viviendas para universitarios
-- ============================================================
-- Este script crea la base de datos InkaRoom completa:
--   1) Crea la base de datos
--   2) Crea todas las tablas (PKs)
--   3) Crea las claves foráneas (FKs)
--   4) Inserta los datos iniciales
--   5) Crea funciones (escalares y de tabla)
--   6) Crea procedimientos almacenados
--   7) Crea triggers de auditoría
--   8) Incluye 18 consultas analíticas de ejemplo (comentadas)
-- ============================================================

-- ============================================================
-- 1. CREACIÓN DE BASE DE DATOS
-- ============================================================
CREATE DATABASE InkaRoom;
GO

USE InkaRoom;
GO

-- ============================================================
-- 2. TABLAS (orden topológico, sin FKs)
-- ============================================================

CREATE TABLE arrendador (
    id_arrendador int NOT NULL,
    nombre_arrendador varchar(250) NOT NULL,
    dni_arrendador varchar(10) NOT NULL,
    correo_electronico varchar(250) NOT NULL,
    telefono varchar(9) NOT NULL,
    PRIMARY KEY (id_arrendador)
);
GO

CREATE TABLE carrera (
    id_carrera int NOT NULL,
    nombre_carrera varchar(250) NOT NULL,
    cantidad_ciclo int NOT NULL,
    PRIMARY KEY (id_carrera)
);
GO

CREATE TABLE cliente (
    id_cliente int NOT NULL,
    nombre varchar(255) NOT NULL,
    apellido varchar(255) NOT NULL,
    edad int NOT NULL,
    correo_electronico varchar(255) NOT NULL,
    fecha_registro date NOT NULL,
    telefono varchar(9) NOT NULL,
    PRIMARY KEY (id_cliente)
);
GO

CREATE TABLE descuento (
    id_descuento int NOT NULL,
    tipo_descuento varchar(200) NOT NULL,
    porcen_descuento varchar(100) NOT NULL,
    PRIMARY KEY (id_descuento)
);
GO

CREATE TABLE metodo_pago (
    id_metodo_pago int NOT NULL,
    tipo_metodo varchar(150) NOT NULL,
    PRIMARY KEY (id_metodo_pago)
);
GO

CREATE TABLE universidad (
    id_universidad int NOT NULL,
    nombre_institucion varchar(100) NOT NULL,
    nombre_rector varchar(250) NOT NULL,
    distrito_ubicacion varchar(255) NOT NULL,
    fecha_creacion date NOT NULL,
    PRIMARY KEY (id_universidad)
);
GO

CREATE TABLE vivienda (
    id_vivienda int NOT NULL,
    id_arrendador int NOT NULL,
    ubicacion varchar(100) NOT NULL,
    metros_cuadrado float NOT NULL,
    cantidad_cuarto int NOT NULL,
    cantidad_piso int NOT NULL,
    servicio_incluido varchar(250) NOT NULL,
    PRIMARY KEY (id_vivienda)
);
GO

CREATE TABLE universidad_carrera (
    id_universidad int NOT NULL,
    id_carrera int NOT NULL,
    PRIMARY KEY (id_universidad, id_carrera)
);
GO

CREATE TABLE universitario (
    codigo_universitario int NOT NULL,
    id_universidad int NOT NULL,
    id_cliente int NOT NULL,
    id_carrera int NOT NULL,
    ciclo_academico varchar(40) NOT NULL,
    tipo_beca varchar(255) NOT NULL,
    ponderado_actual varchar(100) NOT NULL,
    id_descuento int NOT NULL,
    PRIMARY KEY (codigo_universitario)
);
GO

CREATE TABLE verificacion (
    id_verificacion int NOT NULL,
    id_arrendador int NOT NULL,
    id_nivel_socioeconomico int NOT NULL,
    estado_civil varchar(230) NOT NULL,
    nivel_socieconomico varchar(250) NOT NULL,
    fecha_verificacion date NOT NULL,
    PRIMARY KEY (id_verificacion)
);
GO

CREATE TABLE contrato (
    id_contrato int NOT NULL,
    id_arrendador int NOT NULL,
    id_cliente int NOT NULL,
    id_vivienda int NOT NULL,
    precio_garantia decimal(10, 2) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_finalizacion date NOT NULL,
    PRIMARY KEY (id_contrato)
);
GO

CREATE TABLE visita (
    id_cliente int NOT NULL,
    id_vivienda int NOT NULL,
    dia_visita varchar(10) NOT NULL,
    duracion_visita time(7) NOT NULL,
    PRIMARY KEY (id_cliente, id_vivienda)
);
GO

CREATE TABLE reseña (
    id_reseña int NOT NULL,
    id_arrendador int NOT NULL,
    id_vivienda int NOT NULL,
    valoracion int NOT NULL,
    comentario_opcional varchar(250) NULL,
    fecha_reseña date NOT NULL,
    id_cliente int NOT NULL,
    PRIMARY KEY (id_reseña)
);
GO

CREATE TABLE pago (
    id_pago int NOT NULL,
    id_contrato int NOT NULL,
    id_metodo_pago int NOT NULL,
    frecuencia varchar(15) NOT NULL,
    monto decimal(10, 2) NOT NULL,
    tiempo_pago time(7) NOT NULL,
    PRIMARY KEY (id_pago)
);
GO

CREATE TABLE comprobante (
    id_comprobante int NOT NULL,
    id_pago int NOT NULL,
    tipo_comprobante varchar(250) NOT NULL,
    fecha_comprobante date NOT NULL,
    PRIMARY KEY (id_comprobante)
);
GO

CREATE TABLE auditoria_contratos (
    id_auditoria int IDENTITY(1,1) NOT NULL,
    id_contrato int NOT NULL,
    id_cliente int NOT NULL,
    id_vivienda int NOT NULL,
    precio_garantia decimal(10, 2) NOT NULL,
    fecha_registro datetime NOT NULL,
    PRIMARY KEY (id_auditoria)
);
GO

CREATE TABLE historial_precios (
    id_historial int IDENTITY(1,1) NOT NULL,
    id_pago int NOT NULL,
    id_contrato int NOT NULL,
    precio_anterior decimal(10, 2) NOT NULL,
    precio_nuevo decimal(10, 2) NOT NULL,
    fecha_cambio datetime NOT NULL,
    PRIMARY KEY (id_historial)
);
GO

-- ============================================================
-- 3. CLAVES FORÁNEAS (FOREIGN KEYS)
-- ============================================================

ALTER TABLE vivienda ADD CONSTRAINT FK_arrendador_TO_vivienda
    FOREIGN KEY (id_arrendador) REFERENCES arrendador (id_arrendador);
GO

ALTER TABLE universidad_carrera ADD CONSTRAINT FK_universidad_TO_universidad_carrera
    FOREIGN KEY (id_universidad) REFERENCES universidad (id_universidad);
GO

ALTER TABLE universidad_carrera ADD CONSTRAINT FK_carrera_TO_universidad_carrera
    FOREIGN KEY (id_carrera) REFERENCES carrera (id_carrera);
GO

ALTER TABLE universitario ADD CONSTRAINT FK_universidad_TO_universitario
    FOREIGN KEY (id_universidad) REFERENCES universidad (id_universidad);
GO

ALTER TABLE universitario ADD CONSTRAINT FK_cliente_TO_universitario
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
GO

ALTER TABLE universitario ADD CONSTRAINT FK_carrera_TO_universitario
    FOREIGN KEY (id_carrera) REFERENCES carrera (id_carrera);
GO

ALTER TABLE universitario ADD CONSTRAINT FK_descuento_TO_universitario
    FOREIGN KEY (id_descuento) REFERENCES descuento (id_descuento);
GO

ALTER TABLE verificacion ADD CONSTRAINT FK_arrendador_TO_verificacion
    FOREIGN KEY (id_arrendador) REFERENCES arrendador (id_arrendador);
GO

ALTER TABLE contrato ADD CONSTRAINT FK_arrendador_TO_contrato
    FOREIGN KEY (id_arrendador) REFERENCES arrendador (id_arrendador);
GO

ALTER TABLE contrato ADD CONSTRAINT FK_cliente_TO_contrato
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
GO

ALTER TABLE contrato ADD CONSTRAINT FK_vivienda_TO_contrato
    FOREIGN KEY (id_vivienda) REFERENCES vivienda (id_vivienda);
GO

ALTER TABLE visita ADD CONSTRAINT FK_cliente_TO_visita
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
GO

ALTER TABLE visita ADD CONSTRAINT FK_vivienda_TO_visita
    FOREIGN KEY (id_vivienda) REFERENCES vivienda (id_vivienda);
GO

ALTER TABLE reseña ADD CONSTRAINT FK_arrendador_TO_reseña
    FOREIGN KEY (id_arrendador) REFERENCES arrendador (id_arrendador);
GO

ALTER TABLE reseña ADD CONSTRAINT FK_cliente_TO_reseña
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
GO

ALTER TABLE reseña ADD CONSTRAINT FK_vivienda_TO_reseña
    FOREIGN KEY (id_vivienda) REFERENCES vivienda (id_vivienda);
GO

ALTER TABLE pago ADD CONSTRAINT FK_contrato_TO_pago
    FOREIGN KEY (id_contrato) REFERENCES contrato (id_contrato);
GO

ALTER TABLE pago ADD CONSTRAINT FK_metodo_pago_TO_pago
    FOREIGN KEY (id_metodo_pago) REFERENCES metodo_pago (id_metodo_pago);
GO

ALTER TABLE comprobante ADD CONSTRAINT FK_pago_TO_comprobante
    FOREIGN KEY (id_pago) REFERENCES pago (id_pago);
GO

ALTER TABLE auditoria_contratos ADD CONSTRAINT FK_contrato_TO_auditoria_contratos
    FOREIGN KEY (id_contrato) REFERENCES contrato (id_contrato);
GO

ALTER TABLE historial_precios ADD CONSTRAINT FK_pago_TO_historial_precios
    FOREIGN KEY (id_pago) REFERENCES pago (id_pago);
GO

ALTER TABLE historial_precios ADD CONSTRAINT FK_contrato_TO_historial_precios
    FOREIGN KEY (id_contrato) REFERENCES contrato (id_contrato);
GO

-- ============================================================
-- 4. DATOS (INSERTs en orden de dependencias)
-- ============================================================

-- Universidades
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (1, N'Universidad Nacional Mayor de San Marcos', N'Dr. Jeri Ramón Ruffner', N'Lima', CAST(N'1551-05-12' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (2, N'Pontificia Universidad Católica del Perú', N'Dr. Carlos Garatea Grau', N'San Miguel', CAST(N'1917-03-24' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (3, N'Universidad Nacional de Ingeniería', N'Dr. Germán Schlatter', N'Rímac', CAST(N'1876-07-18' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (4, N'Universidad Peruana Cayetano Heredia', N'Dr. Enrique Castañeda', N'San Martín de Porres', CAST(N'1961-09-22' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (5, N'Universidad Nacional Agraria La Molina', N'Dra. María Elisa Quinteros', N'La Molina', CAST(N'1902-07-22' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (6, N'Universidad de Lima', N'Dr. Luis Ramírez Gastón', N'Santiago de Surco', CAST(N'1962-04-25' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (7, N'Universidad del Pacífico', N'Dr. Eduardo Morón', N'Jesús María', CAST(N'1962-03-07' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (8, N'Universidad San Ignacio de Loyola', N'Dr. Raúl Diez Canseco', N'La Molina', CAST(N'1995-12-07' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (9, N'Universidad Peruana de Ciencias Aplicadas', N'Dr. Edward Roekaert', N'Santiago de Surco', CAST(N'1994-01-05' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (10, N'Universidad ESAN', N'Dra. Lydia Arbaiza', N'Santiago de Surco', CAST(N'1963-07-25' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (11, N'Universidad Nacional Federico Villarreal', N'Dr. José Cercado', N'Lima', CAST(N'1963-10-30' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (12, N'Universidad Tecnológica del Perú', N'Dr. José Huamán', N'Lima', CAST(N'1997-09-08' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (13, N'Universidad Ricardo Palma', N'Dr. Iván Rodríguez', N'Santiago de Surco', CAST(N'1969-07-01' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (14, N'Universidad de San Martín de Porres', N'Dr. Raúl Bao', N'Santa Anita', CAST(N'1962-05-17' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (15, N'Universidad Nacional del Callao', N'Dr. Alejandro Vega', N'Callao', CAST(N'1966-08-24' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (16, N'Universidad Continental', N'Dr. Fernando Barrios', N'Miraflores', CAST(N'1998-02-13' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (17, N'Universidad Científica del Sur', N'Dr. José Valdez', N'Villa El Salvador', CAST(N'1998-12-02' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (18, N'Universidad Privada del Norte', N'Dr. Hugo Lezama', N'Los Olivos', CAST(N'1994-03-21' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (19, N'Universidad César Vallejo', N'Dr. César Acuña', N'Los Olivos', CAST(N'1991-09-12' AS Date));
INSERT INTO universidad (id_universidad, nombre_institucion, nombre_rector, distrito_ubicacion, fecha_creacion) VALUES (20, N'Universidad Inca Garcilaso de la Vega', N'Dr. Luis Cervantes', N'Lima', CAST(N'1964-12-21' AS Date));
GO

-- Carreras
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (1, N'Ingeniería de Sistemas', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (2, N'Administración de Empresas', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (3, N'Derecho', 12);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (4, N'Medicina Humana', 14);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (5, N'Contabilidad', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (6, N'Ingeniería Civil', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (7, N'Arquitectura', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (8, N'Psicología', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (9, N'Economía', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (10, N'Marketing', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (11, N'Ingeniería Industrial', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (12, N'Comunicaciones', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (13, N'Enfermería', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (14, N'Ingeniería Electrónica', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (15, N'Diseño Gráfico', 8);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (16, N'Turismo y Hotelería', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (17, N'Ingeniería Ambiental', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (18, N'Nutrición', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (19, N'Educación', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (20, N'Ingeniería Mecánica', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (21, N'Odontología', 12);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (22, N'Ingeniería de Software', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (23, N'Biología', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (24, N'Física', 10);
INSERT INTO carrera (id_carrera, nombre_carrera, cantidad_ciclo) VALUES (25, N'Química', 10);
GO

-- Universidad-Carrera (relación N:M)
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (1, 1);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (1, 3);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (1, 4);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (1, 9);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (2, 1);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (2, 2);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (2, 3);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (2, 9);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (3, 1);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (3, 6);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (3, 11);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (3, 14);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (4, 4);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (4, 8);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (4, 13);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (4, 18);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (5, 17);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (5, 23);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (5, 24);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (5, 25);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (6, 2);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (6, 9);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (6, 10);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (6, 12);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (7, 2);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (7, 5);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (7, 9);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (8, 2);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (8, 10);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (8, 16);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (8, 22);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (9, 1);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (9, 2);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (9, 7);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (9, 11);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (10, 2);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (10, 9);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (10, 10);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (11, 1);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (11, 5);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (11, 6);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (12, 1);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (12, 11);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (12, 14);
INSERT INTO universidad_carrera (id_universidad, id_carrera) VALUES (12, 22);
GO

-- Arrendadores
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (1, N'María del Carmen Rodríguez', N'45678912', N'maria.rodriguez@gmail.com', N'987654321');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (2, N'José Antonio Fernández', N'12345678', N'jose.fernandez@hotmail.com', N'998877665');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (3, N'Carmen Rosa Pérez', N'23456789', N'carmen.perez@yahoo.com', N'965432187');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (4, N'Luis Alberto Gómez', N'34567890', N'luis.gomez@outlook.com', N'976543210');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (5, N'Ana Patricia Torres', N'45678901', N'ana.torres@gmail.com', N'987654320');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (6, N'Carlos Eduardo Vargas', N'56789012', N'carlos.vargas@hotmail.com', N'998765431');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (7, N'Rosa María Díaz', N'67890123', N'rosa.diaz@gmail.com', N'965321478');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (8, N'Roberto Carlos Mendoza', N'78901234', N'roberto.mendoza@yahoo.com', N'976432109');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (9, N'Patricia Elena Sánchez', N'89012345', N'patricia.sanchez@outlook.com', N'987543210');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (10, N'Fernando José Ramírez', N'90123456', N'fernando.ramirez@gmail.com', N'998654321');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (11, N'Mónica Cecilia Castro', N'01234567', N'monica.castro@hotmail.com', N'965210987');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (12, N'Jorge Luis Herrera', N'11234567', N'jorge.herrera@gmail.com', N'976321098');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (13, N'Sofía Isabel Flores', N'22345678', N'sofia.flores@yahoo.com', N'987432109');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (14, N'Miguel Ángel Rojas', N'33456789', N'miguel.rojas@outlook.com', N'998543210');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (15, N'Lucía Fernanda Morales', N'44567890', N'lucia.morales@gmail.com', N'965109876');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (16, N'Ricardo Antonio Vega', N'55678901', N'ricardo.vega@hotmail.com', N'976210987');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (17, N'Diana Carolina Ortiz', N'66789012', N'diana.ortiz@gmail.com', N'987321098');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (18, N'Andrés Felipe Ruiz', N'77890123', N'andres.ruiz@yahoo.com', N'998432109');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (19, N'Gabriela Roxana Medina', N'88901234', N'gabriela.medina@outlook.com', N'965098765');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (20, N'Pablo Enrique Gutiérrez', N'99012345', N'pablo.gutierrez@gmail.com', N'976109876');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (21, N'Claudia Beatriz Silva', N'10123456', N'claudia.silva@hotmail.com', N'987210987');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (22, N'Javier Eduardo Paredes', N'21234567', N'javier.paredes@gmail.com', N'998321098');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (23, N'Verónica Alejandra Campos', N'32345678', N'veronica.campos@yahoo.com', N'965987654');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (24, N'Martín Alberto Quispe', N'43456789', N'martin.quispe@outlook.com', N'976098765');
INSERT INTO arrendador (id_arrendador, nombre_arrendador, dni_arrendador, correo_electronico, telefono) VALUES (25, N'Sandra Liliana Chávez', N'54567890', N'sandra.chavez@gmail.com', N'987109876');
GO

-- Descuentos / Becas
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (1, N'Beca Completa', N'100%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (2, N'Media Beca', N'50%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (3, N'Tercio Superior', N'30%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (4, N'Quinto Superior', N'20%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (5, N'Beca Deportiva', N'40%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (6, N'Beca Cultural', N'35%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (7, N'Beca Académica', N'45%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (8, N'Sin Beca', N'0%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (9, N'Beca Socioeconómica', N'60%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (10, N'Beca de Honor', N'75%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (11, N'Beca Parcial 25%', N'25%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (12, N'Beca Parcial 15%', N'15%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (13, N'Beca de Excelencia', N'80%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (14, N'Beca de Investigación', N'55%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (15, N'Beca de Idiomas', N'30%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (16, N'Beca Regional', N'40%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (17, N'Beca de Liderazgo', N'35%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (18, N'Beca de Innovación', N'50%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (19, N'Beca de Voluntariado', N'25%');
INSERT INTO descuento (id_descuento, tipo_descuento, porcen_descuento) VALUES (20, N'Beca de Emprendimiento', N'45%');
GO

-- Clientes
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (1, N'Juan Carlos', N'Pérez Sánchez', 20, N'juan.perez@uni.pe', CAST(N'2024-01-15' AS Date), N'912345678');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (2, N'María Fernanda', N'González López', 19, N'maria.gonzalez@pucp.edu.pe', CAST(N'2024-01-20' AS Date), N'923456789');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (3, N'Diego Alejandro', N'Martínez Rojas', 21, N'diego.martinez@unmsm.edu.pe', CAST(N'2024-02-10' AS Date), N'934567890');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (4, N'Camila Andrea', N'Rodríguez Castro', 20, N'camila.rodriguez@ulima.edu.pe', CAST(N'2024-02-15' AS Date), N'945678901');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (5, N'Sebastián José', N'Flores Mendoza', 22, N'sebastian.flores@uni.pe', CAST(N'2024-02-20' AS Date), N'956789012');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (6, N'Valentina Isabel', N'Torres Vargas', 19, N'valentina.torres@pucp.edu.pe', CAST(N'2024-03-05' AS Date), N'967890123');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (7, N'Mateo Antonio', N'Ramírez Díaz', 21, N'mateo.ramirez@upch.edu.pe', CAST(N'2024-03-10' AS Date), N'978901234');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (8, N'Sofía Carolina', N'Hernández Silva', 20, N'sofia.hernandez@unmsm.edu.pe', CAST(N'2024-03-15' AS Date), N'989012345');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (9, N'Lucas Eduardo', N'García Morales', 22, N'lucas.garcia@uni.pe', CAST(N'2024-03-20' AS Date), N'990123456');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (10, N'Isabella Beatriz', N'López Vega', 19, N'isabella.lopez@ulima.edu.pe', CAST(N'2024-04-01' AS Date), N'901234567');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (11, N'Santiago Miguel', N'Sánchez Ortiz', 21, N'santiago.sanchez@upc.edu.pe', CAST(N'2024-04-05' AS Date), N'912345679');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (12, N'Emma Valentina', N'Díaz Ruiz', 20, N'emma.diaz@pucp.edu.pe', CAST(N'2024-04-10' AS Date), N'923456790');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (13, N'Nicolás Daniel', N'Morales Medina', 22, N'nicolas.morales@uni.pe', CAST(N'2024-04-15' AS Date), N'934567801');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (14, N'Mía Alejandra', N'Castro Gutiérrez', 19, N'mia.castro@unmsm.edu.pe', CAST(N'2024-04-20' AS Date), N'945678912');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (15, N'Benjamín Rafael', N'Vargas Silva', 21, N'benjamin.vargas@upch.edu.pe', CAST(N'2024-05-01' AS Date), N'956789023');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (16, N'Luciana Sofía', N'Fernández Paredes', 20, N'luciana.fernandez@ulima.edu.pe', CAST(N'2024-05-05' AS Date), N'967890134');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (17, N'Matías Andrés', N'Rojas Campos', 22, N'matias.rojas@upc.edu.pe', CAST(N'2024-05-10' AS Date), N'978901245');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (18, N'Catalina María', N'Mendoza Quispe', 19, N'catalina.mendoza@pucp.edu.pe', CAST(N'2024-05-15' AS Date), N'989012356');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (19, N'Gabriel Ernesto', N'Torres Chávez', 21, N'gabriel.torres@uni.pe', CAST(N'2024-05-20' AS Date), N'990123467');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (20, N'Antonella Daniela', N'Pérez Huamán', 20, N'antonella.perez@unmsm.edu.pe', CAST(N'2024-06-01' AS Date), N'901234578');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (21, N'Leonardo José', N'González Núñez', 22, N'leonardo.gonzalez@upch.edu.pe', CAST(N'2024-06-05' AS Date), N'912345680');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (22, N'Renata Carolina', N'Martínez Ramos', 19, N'renata.martinez@ulima.edu.pe', CAST(N'2024-06-10' AS Date), N'923456791');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (23, N'Thiago Alexander', N'Rodríguez León', 21, N'thiago.rodriguez@upc.edu.pe', CAST(N'2024-06-15' AS Date), N'934567802');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (24, N'Julieta Fernanda', N'Flores Salas', 20, N'julieta.flores@pucp.edu.pe', CAST(N'2024-06-20' AS Date), N'945678913');
INSERT INTO cliente (id_cliente, nombre, apellido, edad, correo_electronico, fecha_registro, telefono) VALUES (25, N'Joaquín David', N'Ramírez Vera', 22, N'joaquin.ramirez@uni.pe', CAST(N'2024-06-25' AS Date), N'956789024');
GO

-- Universitarios
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20190123, 6, 10, 2, N'10mo ciclo', N'Media Beca', N'16.5', 2);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20190124, 1, 20, 3, N'12vo ciclo', N'Beca Regional', N'15.6', 16);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20192345, 2, 2, 2, N'10mo ciclo', N'Media Beca', N'16.2', 2);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20192346, 2, 12, 8, N'9no ciclo', N'Tercio Superior', N'16.8', 3);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20192347, 6, 22, 2, N'9no ciclo', N'Media Beca', N'16.1', 2);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20194567, 6, 4, 9, N'9no ciclo', N'Beca Académica', N'17.1', 7);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20194568, 5, 14, 17, N'5to ciclo', N'Quinto Superior', N'14.2', 4);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20194569, 2, 24, 2, N'10mo ciclo', N'Tercio Superior', N'16.7', 3);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20196789, 2, 6, 2, N'11vo ciclo', N'Beca de Honor', N'17.8', 10);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20196790, 6, 16, 9, N'10mo ciclo', N'Media Beca', N'15.8', 2);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20198901, 1, 8, 3, N'12vo ciclo', N'Tercio Superior', N'16.0', 3);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20198902, 2, 18, 2, N'11vo ciclo', N'Tercio Superior', N'16.3', 3);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20201234, 1, 1, 1, N'8vo ciclo', N'Tercio Superior', N'15.8', 3);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20201235, 9, 11, 1, N'8vo ciclo', N'Beca Cultural', N'15.2', 6);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20201236, 4, 21, 4, N'6to ciclo', N'Beca de Honor', N'17.9', 10);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20203456, 3, 3, 1, N'6to ciclo', N'Quinto Superior', N'14.5', 4);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20203457, 3, 13, 11, N'6to ciclo', N'Beca de Excelencia', N'17.5', 13);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20203458, 9, 23, 7, N'5to ciclo', N'Beca de Liderazgo', N'15.4', 17);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20205678, 1, 5, 1, N'5to ciclo', N'Sin Beca', N'13.2', 8);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20205679, 4, 15, 13, N'4to ciclo', N'Beca Académica', N'16.9', 7);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20205680, 3, 25, 1, N'7mo ciclo', N'Beca de Innovación', N'17.0', 18);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20207890, 4, 7, 4, N'3er ciclo', N'Beca Socioeconómica', N'15.5', 9);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20207891, 9, 17, 11, N'7mo ciclo', N'Beca de Investigación', N'17.2', 14);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20209012, 3, 9, 6, N'7mo ciclo', N'Beca Deportiva', N'14.8', 5);
INSERT INTO universitario (codigo_universitario, id_universidad, id_cliente, id_carrera, ciclo_academico, tipo_beca, ponderado_actual, id_descuento) VALUES (20209013, 3, 19, 1, N'8vo ciclo', N'Sin Beca', N'13.8', 8);
GO

-- Viviendas
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (1, 1, N'Av. Universitaria 1234, San Miguel', 80.5, 3, 2, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (2, 2, N'Jr. Ancash 567, Lima', 65, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (3, 3, N'Av. La Marina 890, Pueblo Libre', 95, 4, 2, N'Luz, Agua, Internet, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (4, 4, N'Calle Los Olivos 234, San Miguel', 70, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (5, 5, N'Av. Salaverry 456, Jesús María', 85, 3, 2, N'Luz, Agua, Internet, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (6, 6, N'Jr. Iquique 789, Breña', 60, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (7, 7, N'Av. Brasil 1234, Magdalena', 75, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (8, 8, N'Calle Los Pinos 345, Lince', 90, 4, 2, N'Luz, Agua, Internet, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (9, 9, N'Av. Arequipa 678, Lima', 100, 4, 3, N'Luz, Agua, Internet, Cable, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (10, 10, N'Jr. Lampa 901, Lima', 55, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (11, 11, N'Av. Colonial 2345, Callao', 82, 3, 2, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (12, 12, N'Calle Las Flores 456, San Miguel', 78, 3, 1, N'Luz, Agua, Internet, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (13, 13, N'Av. Venezuela 789, Lima', 68, 2, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (14, 14, N'Jr. Washington 123, Lima', 92, 4, 2, N'Luz, Agua, Internet, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (15, 15, N'Av. Tacna 456, Lima', 72, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (16, 16, N'Calle San Martín 789, Pueblo Libre', 88, 3, 2, N'Luz, Agua, Internet, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (17, 17, N'Av. Sucre 1012, Magdalena', 76, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (18, 18, N'Jr. Cusco 345, Lima', 64, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (19, 19, N'Av. Alfonso Ugarte 678, Lima', 86, 3, 2, N'Luz, Agua, Internet, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (20, 20, N'Calle Los Laureles 901, San Miguel', 94, 4, 2, N'Luz, Agua, Internet, Cable, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (21, 21, N'Av. Arica 234, Breña', 62, 2, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (22, 22, N'Jr. Huancayo 567, Lima', 74, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (23, 23, N'Av. Grau 890, Lima', 98, 4, 3, N'Luz, Agua, Internet, Cable, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (24, 24, N'Calle Mercurio 123, Lince', 66, 2, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (25, 25, N'Av. Pershing 456, Magdalena', 84, 3, 2, N'Luz, Agua, Internet, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (26, 1, N'Av. Universitaria 5678, San Miguel', 75, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (27, 1, N'Jr. Los Eucaliptos 234, San Miguel', 85, 3, 2, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (28, 2, N'Av. Colonial 456, Lima', 70, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (29, 3, N'Calle Las Rosas 789, Pueblo Libre', 90, 4, 2, N'Luz, Agua, Internet, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (30, 3, N'Av. Sucre 345, Pueblo Libre', 80, 3, 2, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (31, 4, N'Jr. Los Pinos 567, San Miguel', 65, 2, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (32, 5, N'Av. Javier Prado 890, San Isidro', 95, 4, 2, N'Luz, Agua, Internet, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (33, 5, N'Calle Las Begonias 123, San Isidro', 88, 3, 2, N'Luz, Agua, Internet, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (34, 6, N'Av. Angamos 456, Miraflores', 78, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (35, 7, N'Jr. Independencia 789, Breña', 60, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (36, 8, N'Calle Los Sauces 234, Lince', 92, 4, 2, N'Luz, Agua, Internet, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (37, 9, N'Av. Petit Thouars 567, Lima', 105, 4, 3, N'Luz, Agua, Internet, Cable, Gas');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (38, 10, N'Jr. Camaná 890, Lima', 58, 2, 1, N'Luz, Agua');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (39, 11, N'Av. La Marina 1234, Pueblo Libre', 83, 3, 2, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (40, 12, N'Calle Santa Rosa 345, San Miguel', 76, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (41, 1, N'Av. La Marina 123, San Miguel', 75, 3, 1, N'Luz, Agua, Internet');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (42, 3, N'Av. Arequipa 789, Lima', 80, 2, 2, N'Luz, Agua, Cable');
INSERT INTO vivienda (id_vivienda, id_arrendador, ubicacion, metros_cuadrado, cantidad_cuarto, cantidad_piso, servicio_incluido) VALUES (43, 5, N'Calle Los Cedros 555, Miraflores', 95, 4, 2, N'Luz, Agua, Internet, Gas');
GO

-- Verificaciones de arrendadores
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (1, 1, 3, N'Casado', N'Clase Media', CAST(N'2024-01-10' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (2, 2, 4, N'Soltero', N'Clase Media Alta', CAST(N'2024-01-12' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (3, 3, 3, N'Casado', N'Clase Media', CAST(N'2024-01-15' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (4, 4, 5, N'Viudo', N'Clase Alta', CAST(N'2024-01-18' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (5, 5, 3, N'Casado', N'Clase Media', CAST(N'2024-01-20' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (6, 6, 4, N'Divorciado', N'Clase Media Alta', CAST(N'2024-01-22' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (7, 7, 2, N'Soltero', N'Clase Media Baja', CAST(N'2024-01-25' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (8, 8, 3, N'Casado', N'Clase Media', CAST(N'2024-01-28' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (9, 9, 4, N'Casado', N'Clase Media Alta', CAST(N'2024-02-01' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (10, 10, 5, N'Soltero', N'Clase Alta', CAST(N'2024-02-03' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (11, 11, 3, N'Divorciado', N'Clase Media', CAST(N'2024-02-05' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (12, 12, 4, N'Casado', N'Clase Media Alta', CAST(N'2024-02-08' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (13, 13, 3, N'Soltero', N'Clase Media', CAST(N'2024-02-10' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (14, 14, 4, N'Casado', N'Clase Media Alta', CAST(N'2024-02-12' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (15, 15, 2, N'Viudo', N'Clase Media Baja', CAST(N'2024-02-15' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (16, 16, 5, N'Casado', N'Clase Alta', CAST(N'2024-02-18' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (17, 17, 3, N'Soltero', N'Clase Media', CAST(N'2024-02-20' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (18, 18, 4, N'Divorciado', N'Clase Media Alta', CAST(N'2024-02-22' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (19, 19, 3, N'Casado', N'Clase Media', CAST(N'2024-02-25' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (20, 20, 4, N'Soltero', N'Clase Media Alta', CAST(N'2024-02-28' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (21, 21, 3, N'Casado', N'Clase Media', CAST(N'2024-03-01' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (22, 22, 5, N'Divorciado', N'Clase Alta', CAST(N'2024-03-03' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (23, 23, 2, N'Soltero', N'Clase Media Baja', CAST(N'2024-03-05' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (24, 24, 3, N'Casado', N'Clase Media', CAST(N'2024-03-08' AS Date));
INSERT INTO verificacion (id_verificacion, id_arrendador, id_nivel_socioeconomico, estado_civil, nivel_socieconomico, fecha_verificacion) VALUES (25, 25, 4, N'Viudo', N'Clase Media Alta', CAST(N'2024-03-10' AS Date));
GO

-- Visitas
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (1, 1, N'Lunes', CAST(N'01:00:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (2, 2, N'Martes', CAST(N'00:45:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (3, 3, N'Miércoles', CAST(N'01:15:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (4, 4, N'Jueves', CAST(N'00:30:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (5, 5, N'Viernes', CAST(N'01:00:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (6, 6, N'Sábado', CAST(N'01:30:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (7, 7, N'Lunes', CAST(N'00:45:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (8, 8, N'Martes', CAST(N'01:00:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (9, 9, N'Miércoles', CAST(N'01:20:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (10, 10, N'Jueves', CAST(N'00:40:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (11, 11, N'Viernes', CAST(N'01:00:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (12, 12, N'Sábado', CAST(N'01:15:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (13, 13, N'Lunes', CAST(N'00:50:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (14, 14, N'Martes', CAST(N'01:05:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (15, 15, N'Miércoles', CAST(N'00:35:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (16, 16, N'Jueves', CAST(N'01:10:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (17, 17, N'Viernes', CAST(N'00:55:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (18, 18, N'Sábado', CAST(N'01:25:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (19, 19, N'Lunes', CAST(N'01:00:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (20, 20, N'Martes', CAST(N'01:30:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (21, 21, N'Miércoles', CAST(N'00:45:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (22, 22, N'Jueves', CAST(N'01:00:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (23, 23, N'Viernes', CAST(N'01:20:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (24, 24, N'Sábado', CAST(N'00:40:00' AS Time));
INSERT INTO visita (id_cliente, id_vivienda, dia_visita, duracion_visita) VALUES (25, 25, N'Lunes', CAST(N'01:15:00' AS Time));
GO

-- Métodos de pago
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (1, N'Transferencia Bancaria');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (2, N'Yape');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (3, N'Plin');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (4, N'Efectivo');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (5, N'Depósito Bancario');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (6, N'Tarjeta de Crédito');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (7, N'Tarjeta de Débito');
INSERT INTO metodo_pago (id_metodo_pago, tipo_metodo) VALUES (8, N'PayPal');
GO

-- Contratos
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (1, 1, 1, 1, CAST(1200.00 AS Decimal(10, 2)), CAST(N'2024-03-01' AS Date), CAST(N'2024-08-31' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (2, 2, 2, 2, CAST(900.00 AS Decimal(10, 2)), CAST(N'2024-03-01' AS Date), CAST(N'2024-12-31' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (3, 3, 3, 3, CAST(1500.00 AS Decimal(10, 2)), CAST(N'2024-02-15' AS Date), CAST(N'2024-08-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (4, 4, 4, 4, CAST(1100.00 AS Decimal(10, 2)), CAST(N'2024-03-15' AS Date), CAST(N'2024-09-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (5, 5, 5, 5, CAST(1300.00 AS Decimal(10, 2)), CAST(N'2024-04-01' AS Date), CAST(N'2024-10-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (6, 6, 6, 6, CAST(850.00 AS Decimal(10, 2)), CAST(N'2024-02-01' AS Date), CAST(N'2024-07-31' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (7, 7, 7, 7, CAST(1050.00 AS Decimal(10, 2)), CAST(N'2024-03-10' AS Date), CAST(N'2024-09-10' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (8, 8, 8, 8, CAST(1400.00 AS Decimal(10, 2)), CAST(N'2024-04-15' AS Date), CAST(N'2024-10-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (9, 9, 9, 9, CAST(1600.00 AS Decimal(10, 2)), CAST(N'2024-03-20' AS Date), CAST(N'2024-12-20' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (10, 10, 10, 10, CAST(800.00 AS Decimal(10, 2)), CAST(N'2024-02-20' AS Date), CAST(N'2024-08-20' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (11, 11, 11, 11, CAST(1250.00 AS Decimal(10, 2)), CAST(N'2024-04-01' AS Date), CAST(N'2024-10-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (12, 12, 12, 12, CAST(1150.00 AS Decimal(10, 2)), CAST(N'2024-03-05' AS Date), CAST(N'2024-09-05' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (13, 13, 13, 13, CAST(1000.00 AS Decimal(10, 2)), CAST(N'2024-04-10' AS Date), CAST(N'2024-10-10' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (14, 14, 14, 14, CAST(1450.00 AS Decimal(10, 2)), CAST(N'2024-03-25' AS Date), CAST(N'2024-09-25' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (15, 15, 15, 15, CAST(1100.00 AS Decimal(10, 2)), CAST(N'2024-04-05' AS Date), CAST(N'2024-10-05' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (16, 16, 16, 16, CAST(1350.00 AS Decimal(10, 2)), CAST(N'2024-03-15' AS Date), CAST(N'2024-09-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (17, 17, 17, 17, CAST(1100.00 AS Decimal(10, 2)), CAST(N'2024-04-20' AS Date), CAST(N'2024-10-20' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (18, 18, 18, 18, CAST(950.00 AS Decimal(10, 2)), CAST(N'2024-03-01' AS Date), CAST(N'2024-09-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (19, 19, 19, 19, CAST(1300.00 AS Decimal(10, 2)), CAST(N'2024-04-12' AS Date), CAST(N'2024-10-12' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (20, 20, 20, 20, CAST(1500.00 AS Decimal(10, 2)), CAST(N'2024-03-18' AS Date), CAST(N'2024-12-18' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (21, 21, 21, 21, CAST(900.00 AS Decimal(10, 2)), CAST(N'2024-04-08' AS Date), CAST(N'2024-10-08' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (22, 22, 22, 22, CAST(1100.00 AS Decimal(10, 2)), CAST(N'2024-03-22' AS Date), CAST(N'2024-09-22' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (23, 23, 23, 23, CAST(1550.00 AS Decimal(10, 2)), CAST(N'2024-04-15' AS Date), CAST(N'2024-12-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (24, 24, 24, 24, CAST(950.00 AS Decimal(10, 2)), CAST(N'2024-03-28' AS Date), CAST(N'2024-09-28' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (25, 25, 25, 25, CAST(1300.00 AS Decimal(10, 2)), CAST(N'2024-04-18' AS Date), CAST(N'2024-10-18' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (26, 1, 3, 26, CAST(1100.00 AS Decimal(10, 2)), CAST(N'2024-03-15' AS Date), CAST(N'2024-09-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (27, 3, 5, 29, CAST(1400.00 AS Decimal(10, 2)), CAST(N'2024-04-01' AS Date), CAST(N'2024-10-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (28, 5, 7, 32, CAST(1500.00 AS Decimal(10, 2)), CAST(N'2024-03-20' AS Date), CAST(N'2024-09-20' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (29, 8, 9, 36, CAST(1450.00 AS Decimal(10, 2)), CAST(N'2024-04-10' AS Date), CAST(N'2024-10-10' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (30, 9, 11, 37, CAST(1650.00 AS Decimal(10, 2)), CAST(N'2024-03-25' AS Date), CAST(N'2024-12-25' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (101, 1, 3, 26, CAST(1100.00 AS Decimal(10, 2)), CAST(N'2025-01-10' AS Date), CAST(N'2025-06-10' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (102, 2, 4, 27, CAST(1150.00 AS Decimal(10, 2)), CAST(N'2025-02-01' AS Date), CAST(N'2025-07-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (103, 2, 5, 28, CAST(1200.00 AS Decimal(10, 2)), CAST(N'2025-02-15' AS Date), CAST(N'2025-08-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (104, 3, 6, 29, CAST(1300.00 AS Decimal(10, 2)), CAST(N'2025-03-01' AS Date), CAST(N'2025-09-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (105, 3, 7, 30, CAST(1250.00 AS Decimal(10, 2)), CAST(N'2025-03-15' AS Date), CAST(N'2025-09-15' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (106, 3, 8, 31, CAST(1220.00 AS Decimal(10, 2)), CAST(N'2025-03-25' AS Date), CAST(N'2025-09-25' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (107, 4, 9, 32, CAST(900.00 AS Decimal(10, 2)), CAST(N'2025-04-01' AS Date), CAST(N'2025-10-01' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (108, 4, 10, 33, CAST(950.00 AS Decimal(10, 2)), CAST(N'2025-04-10' AS Date), CAST(N'2025-10-10' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (109, 4, 11, 34, CAST(980.00 AS Decimal(10, 2)), CAST(N'2025-04-20' AS Date), CAST(N'2025-10-20' AS Date));
INSERT INTO contrato (id_contrato, id_arrendador, id_cliente, id_vivienda, precio_garantia, fecha_inicio, fecha_finalizacion) VALUES (110, 4, 12, 35, CAST(870.00 AS Decimal(10, 2)), CAST(N'2025-05-01' AS Date), CAST(N'2025-11-01' AS Date));
GO

-- Pagos
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (1, 1, 1, N'Mensual', CAST(600.00 AS Decimal(10, 2)), CAST(N'10:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (2, 2, 2, N'Mensual', CAST(450.00 AS Decimal(10, 2)), CAST(N'14:15:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (3, 3, 3, N'Mensual', CAST(750.00 AS Decimal(10, 2)), CAST(N'09:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (4, 4, 4, N'Mensual', CAST(550.00 AS Decimal(10, 2)), CAST(N'16:45:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (5, 5, 1, N'Mensual', CAST(650.00 AS Decimal(10, 2)), CAST(N'11:20:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (6, 6, 2, N'Mensual', CAST(425.00 AS Decimal(10, 2)), CAST(N'13:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (7, 7, 5, N'Mensual', CAST(525.00 AS Decimal(10, 2)), CAST(N'15:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (8, 8, 1, N'Mensual', CAST(700.00 AS Decimal(10, 2)), CAST(N'10:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (9, 9, 3, N'Mensual', CAST(800.00 AS Decimal(10, 2)), CAST(N'12:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (10, 10, 4, N'Mensual', CAST(400.00 AS Decimal(10, 2)), CAST(N'17:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (11, 11, 2, N'Mensual', CAST(625.00 AS Decimal(10, 2)), CAST(N'09:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (12, 12, 1, N'Mensual', CAST(575.00 AS Decimal(10, 2)), CAST(N'14:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (13, 13, 3, N'Mensual', CAST(500.00 AS Decimal(10, 2)), CAST(N'11:45:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (14, 14, 5, N'Mensual', CAST(725.00 AS Decimal(10, 2)), CAST(N'16:15:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (15, 15, 2, N'Mensual', CAST(550.00 AS Decimal(10, 2)), CAST(N'10:15:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (16, 16, 1, N'Mensual', CAST(675.00 AS Decimal(10, 2)), CAST(N'13:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (17, 17, 4, N'Mensual', CAST(550.00 AS Decimal(10, 2)), CAST(N'15:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (18, 18, 2, N'Mensual', CAST(475.00 AS Decimal(10, 2)), CAST(N'09:45:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (19, 19, 3, N'Mensual', CAST(650.00 AS Decimal(10, 2)), CAST(N'12:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (20, 20, 1, N'Mensual', CAST(750.00 AS Decimal(10, 2)), CAST(N'14:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (21, 21, 2, N'Mensual', CAST(450.00 AS Decimal(10, 2)), CAST(N'11:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (22, 22, 5, N'Mensual', CAST(550.00 AS Decimal(10, 2)), CAST(N'16:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (23, 23, 1, N'Mensual', CAST(775.00 AS Decimal(10, 2)), CAST(N'10:45:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (24, 24, 3, N'Mensual', CAST(475.00 AS Decimal(10, 2)), CAST(N'13:15:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (25, 25, 2, N'Mensual', CAST(650.00 AS Decimal(10, 2)), CAST(N'15:45:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (26, 26, 1, N'Mensual', CAST(550.00 AS Decimal(10, 2)), CAST(N'10:00:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (27, 27, 2, N'Mensual', CAST(700.00 AS Decimal(10, 2)), CAST(N'14:30:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (28, 28, 1, N'Mensual', CAST(750.00 AS Decimal(10, 2)), CAST(N'09:15:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (29, 29, 3, N'Mensual', CAST(725.00 AS Decimal(10, 2)), CAST(N'11:45:00' AS Time));
INSERT INTO pago (id_pago, id_contrato, id_metodo_pago, frecuencia, monto, tiempo_pago) VALUES (30, 30, 2, N'Mensual', CAST(825.00 AS Decimal(10, 2)), CAST(N'13:00:00' AS Time));
GO

-- Comprobantes
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (1, 1, N'Boleta', CAST(N'2024-03-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (2, 2, N'Recibo', CAST(N'2024-03-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (3, 3, N'Factura', CAST(N'2024-03-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (4, 4, N'Boleta', CAST(N'2024-03-20' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (5, 5, N'Recibo', CAST(N'2024-04-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (6, 6, N'Boleta', CAST(N'2024-02-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (7, 7, N'Factura', CAST(N'2024-03-15' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (8, 8, N'Boleta', CAST(N'2024-04-20' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (9, 9, N'Recibo', CAST(N'2024-03-25' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (10, 10, N'Boleta', CAST(N'2024-02-25' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (11, 11, N'Factura', CAST(N'2024-04-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (12, 12, N'Boleta', CAST(N'2024-03-10' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (13, 13, N'Recibo', CAST(N'2024-04-15' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (14, 14, N'Boleta', CAST(N'2024-03-30' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (15, 15, N'Factura', CAST(N'2024-04-10' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (16, 16, N'Boleta', CAST(N'2024-03-20' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (17, 17, N'Recibo', CAST(N'2024-04-25' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (18, 18, N'Boleta', CAST(N'2024-03-05' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (19, 19, N'Factura', CAST(N'2024-04-17' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (20, 20, N'Boleta', CAST(N'2024-03-23' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (21, 21, N'Recibo', CAST(N'2024-04-12' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (22, 22, N'Boleta', CAST(N'2024-03-27' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (23, 23, N'Factura', CAST(N'2024-04-20' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (24, 24, N'Boleta', CAST(N'2024-04-02' AS Date));
INSERT INTO comprobante (id_comprobante, id_pago, tipo_comprobante, fecha_comprobante) VALUES (25, 25, N'Recibo', CAST(N'2024-04-23' AS Date));
GO

-- Reseñas
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (1, 1, 1, 5, N'Excelente ubicación y buen trato del arrendador', CAST(N'2024-04-10' AS Date), 1);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (2, 2, 2, 4, N'Vivienda cómoda pero necesita algunas reparaciones', CAST(N'2024-04-12' AS Date), 2);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (3, 3, 3, 5, N'Perfecta para estudiantes, muy espaciosa', CAST(N'2024-03-20' AS Date), 3);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (4, 4, 4, 4, N'Buena relación calidad-precio', CAST(N'2024-04-18' AS Date), 4);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (5, 5, 5, 5, N'Arrendador muy atento y responsable', CAST(N'2024-05-05' AS Date), 5);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (6, 6, 6, 3, N'Ubicación regular pero económica', CAST(N'2024-03-15' AS Date), 6);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (7, 7, 7, 4, N'Cerca de la universidad, muy conveniente', CAST(N'2024-04-15' AS Date), 7);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (8, 8, 8, 5, N'Instalaciones modernas y limpias', CAST(N'2024-05-18' AS Date), 8);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (9, 9, 9, 5, N'La mejor vivienda que he alquilado', CAST(N'2024-04-25' AS Date), 9);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (10, 10, 10, 3, N'Pequeña pero funcional', CAST(N'2024-03-28' AS Date), 10);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (11, 11, 11, 4, N'Buena opción para estudiantes', CAST(N'2024-05-08' AS Date), 11);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (12, 12, 12, 5, N'Internet rápido y todos los servicios', CAST(N'2024-04-10' AS Date), 12);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (13, 13, 13, 4, N'Ambiente tranquilo para estudiar', CAST(N'2024-05-15' AS Date), 13);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (14, 14, 14, 5, N'Amplia y bien ubicada', CAST(N'2024-04-28' AS Date), 14);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (15, 15, 15, 4, N'Zona segura y accesible', CAST(N'2024-05-10' AS Date), 15);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (16, 16, 16, 5, N'Arrendador muy comprensivo con estudiantes', CAST(N'2024-04-20' AS Date), 16);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (17, 17, 17, 4, N'Buena infraestructura', CAST(N'2024-05-25' AS Date), 17);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (18, 18, 18, 3, N'Precio justo pero algo alejada', CAST(N'2024-04-08' AS Date), 18);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (19, 19, 19, 5, N'Excelente para compartir con compañeros', CAST(N'2024-05-17' AS Date), 19);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (20, 20, 20, 5, N'Totalmente recomendable', CAST(N'2024-04-22' AS Date), 20);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (21, 21, 21, 4, N'Cómoda y económica', CAST(N'2024-05-12' AS Date), 21);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (22, 22, 22, 4, N'Buen mantenimiento', CAST(N'2024-04-25' AS Date), 22);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (23, 23, 23, 5, N'Espaciosa y con todos los servicios', CAST(N'2024-05-20' AS Date), 23);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (24, 24, 24, 3, N'Funcional pero algo pequeña', CAST(N'2024-04-30' AS Date), 24);
INSERT INTO reseña (id_reseña, id_arrendador, id_vivienda, valoracion, comentario_opcional, fecha_reseña, id_cliente) VALUES (25, 25, 25, 5, N'Perfecta ubicación y precio', CAST(N'2024-05-22' AS Date), 25);
GO

-- ============================================================
-- 5. FUNCIONES (escalares y de tabla)
-- ============================================================

-- Función escalar: total de contratos por arrendador
CREATE FUNCTION dbo.fn_total_contratos_arrendador(@id_arrendador int)
RETURNS int
AS
BEGIN
    DECLARE @total_contratos int;
    SELECT @total_contratos = count(c.id_contrato)
    FROM contrato c
    WHERE c.id_arrendador = @id_arrendador;
    RETURN @total_contratos;
END
GO

-- Función escalar: porcentaje de ocupación de un arrendador
CREATE FUNCTION dbo.fn_porcentaje_ocupacion(@id_arrendador int)
RETURNS decimal(5,2)
AS
BEGIN
    DECLARE @total_viviendas int;
    DECLARE @contratos_activos int;
    DECLARE @porcentaje decimal(5,2);

    SELECT @total_viviendas = count(*)
    FROM vivienda
    WHERE id_arrendador = @id_arrendador;

    SET @contratos_activos = dbo.fn_total_contratos_arrendador(@id_arrendador);

    IF @total_viviendas > 0
        SET @porcentaje = (@contratos_activos * 100.0) / @total_viviendas;
    ELSE
        SET @porcentaje = 0;

    RETURN @porcentaje;
END
GO

-- Función escalar: ingreso promedio mensual de un arrendador
CREATE FUNCTION dbo.fn_ingreso_promedio_arrendador(@id_arrendador int)
RETURNS decimal(10,2)
AS
BEGIN
    DECLARE @promedio decimal(10,2);
    SELECT @promedio = avg(p.monto)
    FROM pago p
    JOIN contrato c ON p.id_contrato = c.id_contrato
    WHERE c.id_arrendador = @id_arrendador;
    RETURN @promedio;
END
GO

-- Función de tabla (multi-statement): arrendadores con ocupación >= mínimo
CREATE FUNCTION dbo.fn_arrendadores_ocupacion(@porcentaje_minimo decimal(5,2))
RETURNS @resultado TABLE (
    nombre_arrendador varchar(250),
    total_viviendas int,
    contratos_activos int,
    porcentaje_ocupacion decimal(5,2),
    ingreso_mensual decimal(10,2)
)
AS
BEGIN
    INSERT INTO @resultado
    SELECT a.nombre_arrendador,
           count(DISTINCT v.id_vivienda) AS total_viviendas,
           dbo.fn_total_contratos_arrendador(a.id_arrendador) AS contratos_activos,
           dbo.fn_porcentaje_ocupacion(a.id_arrendador) AS porcentaje_ocupacion,
           sum(p.monto) AS ingreso_mensual
    FROM arrendador a
    LEFT JOIN vivienda v ON a.id_arrendador = v.id_arrendador
    LEFT JOIN contrato c ON v.id_vivienda = c.id_vivienda
    LEFT JOIN pago p ON c.id_contrato = p.id_contrato
    GROUP BY a.id_arrendador, a.nombre_arrendador
    HAVING dbo.fn_porcentaje_ocupacion(a.id_arrendador) >= @porcentaje_minimo;

    RETURN;
END
GO

-- Función de tabla (inline): viviendas filtradas por ubicación
CREATE FUNCTION dbo.fn_viviendas_por_ubicacion(@ubicacion varchar(100))
RETURNS TABLE
AS
RETURN
    SELECT v.id_vivienda, v.ubicacion, v.metros_cuadrado, v.cantidad_cuarto,
           a.nombre_arrendador, p.monto AS precio_mensual
    FROM vivienda v
    JOIN arrendador a ON v.id_arrendador = a.id_arrendador
    JOIN contrato c ON v.id_vivienda = c.id_vivienda
    JOIN pago p ON c.id_contrato = p.id_contrato
    WHERE v.ubicacion LIKE '%' + @ubicacion + '%';
GO

-- Función de tabla (inline): estadísticas por universidad
CREATE FUNCTION dbo.fn_estadisticas_universidad()
RETURNS TABLE
AS
RETURN
    SELECT u.nombre_institucion,
           count(un.codigo_universitario) AS total_estudiantes,
           count(c.id_contrato) AS total_contratos
    FROM universidad u
    JOIN universitario un ON u.id_universidad = un.id_universidad
    LEFT JOIN cliente cl ON un.id_cliente = cl.id_cliente
    LEFT JOIN contrato c ON cl.id_cliente = c.id_cliente
    GROUP BY u.nombre_institucion;
GO

-- Función de tabla (inline): viviendas con monto sobre el promedio
CREATE FUNCTION dbo.fn_viviendas_sobre_promedio()
RETURNS TABLE
AS
RETURN
    SELECT v.ubicacion, v.metros_cuadrado, v.cantidad_cuarto, p.monto, a.nombre_arrendador
    FROM vivienda v
    JOIN arrendador a ON v.id_arrendador = a.id_arrendador
    JOIN contrato c ON v.id_vivienda = c.id_vivienda
    JOIN pago p ON c.id_contrato = p.id_contrato
    WHERE p.monto > (SELECT avg(monto) FROM pago);
GO

-- ============================================================
-- 6. PROCEDIMIENTOS ALMACENADOS
-- ============================================================

-- Reporte de arrendadores con ocupación >= mínimo
CREATE PROCEDURE dbo.sp_reporte_arrendadores(@porcentaje_minimo decimal(5,2))
AS
BEGIN
    SELECT * FROM dbo.fn_arrendadores_ocupacion(@porcentaje_minimo)
    ORDER BY porcentaje_ocupacion DESC, ingreso_mensual DESC;
END
GO

-- Reporte de pagos agrupados por método de pago
CREATE PROCEDURE dbo.sp_reporte_pagos_metodo
AS
BEGIN
    SELECT mp.tipo_metodo,
           count(p.id_pago) AS total_transacciones,
           sum(p.monto) AS monto_total,
           avg(p.monto) AS monto_promedio
    FROM metodo_pago mp
    JOIN pago p ON mp.id_metodo_pago = p.id_metodo_pago
    GROUP BY mp.tipo_metodo
    ORDER BY monto_total DESC;
END
GO

-- ============================================================
-- 7. TRIGGERS
-- ============================================================

-- Trigger AFTER INSERT: registra cada nuevo contrato en auditoria_contratos
CREATE TRIGGER tr_registrar_contrato
ON contrato
AFTER INSERT
AS
BEGIN
    INSERT INTO auditoria_contratos (id_contrato, id_cliente, id_vivienda, precio_garantia, fecha_registro)
    SELECT i.id_contrato, i.id_cliente, i.id_vivienda, i.precio_garantia, getdate()
    FROM inserted i;
END
GO

-- Trigger AFTER UPDATE: registra cambios de monto en historial_precios
CREATE TRIGGER tr_cambio_precio
ON pago
AFTER UPDATE
AS
BEGIN
    INSERT INTO historial_precios (id_pago, id_contrato, precio_anterior, precio_nuevo, fecha_cambio)
    SELECT i.id_pago, i.id_contrato, d.monto, i.monto, getdate()
    FROM inserted i
    JOIN deleted d ON i.id_pago = d.id_pago
    WHERE i.monto != d.monto;
END
GO

-- ============================================================
-- 8. CONSULTAS ANALÍTICAS DE EJEMPLO (comentadas)
-- ============================================================
-- Las 18 consultas siguientes están comentadas para evitar
-- ejecución accidental. Descoméntalas individualmente para probar.
-- ============================================================

-- ------------------------------------------------------------
-- CONSULTA 1: Viviendas con precio de alquiler mensual inferior al promedio general.
-- ------------------------------------------------------------
-- select v.ubicacion, p.monto
-- from vivienda v
-- join contrato c on v.id_vivienda = c.id_vivienda
-- join pago p on c.id_contrato = p.id_contrato
-- where p.monto < (select avg(p2.monto) from pago p2)
-- order by p.monto desc;

-- ------------------------------------------------------------
-- CONSULTA 2: Universidades con más de 3 carreras: total de estudiantes y promedio de alquiler.
-- ------------------------------------------------------------
-- select u.nombre_institucion,
--        count(distinct uc.id_carrera) as total_carreras,
--        count(un.codigo_universitario) as total_estudiantes,
--        avg(p.monto) as promedio_alquiler_estudiantes
-- from universidad u
-- join universidad_carrera uc on u.id_universidad = uc.id_universidad
-- join universitario un on u.id_universidad = un.id_universidad
-- join cliente c on un.id_cliente = c.id_cliente
-- join contrato ct on c.id_cliente = ct.id_cliente
-- join pago p on ct.id_contrato = p.id_contrato
-- group by u.nombre_institucion
-- having count(distinct uc.id_carrera) > 3
-- order by total_estudiantes desc;

-- ------------------------------------------------------------
-- CONSULTA 3: Universidades con mayor demanda de vivienda por estudiantes (carreras, contratos, gasto).
-- ------------------------------------------------------------
-- select u.nombre_institucion,
--        count(distinct uc.id_carrera) as total_carreras,
--        count(un.codigo_universitario) as total_estudiantes,
--        count(ct.id_contrato) as contratos_vivienda,
--        sum(p.monto) as gasto_total_alquiler_mensual,
--        avg(p.monto) as promedio_alquiler
-- from universidad u
-- join universidad_carrera uc on u.id_universidad = uc.id_universidad
-- join universitario un on u.id_universidad = un.id_universidad
-- join cliente c on un.id_cliente = c.id_cliente
-- join contrato ct on c.id_cliente = ct.id_cliente
-- join pago p on ct.id_contrato = p.id_contrato
-- group by u.nombre_institucion
-- having count(distinct uc.id_carrera) > 3
-- order by gasto_total_alquiler_mensual desc;

-- ------------------------------------------------------------
-- CONSULTA 4: Información de clientes universitarios (universidad, carrera, beca y alquiler mensual).
-- ------------------------------------------------------------
-- select c.nombre, c.apellido, u.nombre_institucion, ca.nombre_carrera,
--        un.tipo_beca, p.monto as alquiler_mensual
-- from cliente c
-- join universitario un on c.id_cliente = un.id_cliente
-- join universidad u on un.id_universidad = u.id_universidad
-- join carrera ca on un.id_carrera = ca.id_carrera
-- join contrato ct on c.id_cliente = ct.id_cliente
-- join pago p on ct.id_contrato = p.id_contrato
-- order by p.monto desc;

-- ------------------------------------------------------------
-- CONSULTA 5: Arrendador con la mayor cantidad de viviendas registradas y su ingreso mensual total.
-- ------------------------------------------------------------
-- select a.nombre_arrendador,
--        count(v.id_vivienda) as total_viviendas,
--        sum(p.monto) as ingreso_mensual_total
-- from arrendador a
-- join vivienda v on a.id_arrendador = v.id_arrendador
-- join contrato c on v.id_vivienda = c.id_vivienda
-- join pago p on c.id_contrato = p.id_contrato
-- group by a.nombre_arrendador
-- having count(v.id_vivienda) = (
--     select max(t.total_viviendas)
--     from (
--         select a2.id_arrendador, count(v2.id_vivienda) as total_viviendas
--         from arrendador a2
--         join vivienda v2 on a2.id_arrendador = v2.id_arrendador
--         join contrato c2 on v2.id_vivienda = c2.id_vivienda
--         join pago p2 on c2.id_contrato = p2.id_contrato
--         group by a2.id_arrendador
--     ) as t
-- )
-- order by ingreso_mensual_total desc;

-- ------------------------------------------------------------
-- CONSULTA 6: Cantidad total de contratos asociados a estudiantes según el distrito de su universidad.
-- ------------------------------------------------------------
-- select u.distrito_ubicacion, count(c.id_contrato) as total_contratos
-- from universidad u
-- join universitario un on u.id_universidad = un.id_universidad
-- join cliente cl on un.id_cliente = cl.id_cliente
-- join contrato c on cl.id_cliente = c.id_cliente
-- group by u.distrito_ubicacion
-- having count(c.id_contrato) > 1
-- order by total_contratos desc;

-- ------------------------------------------------------------
-- CONSULTA 7: Uso de la función escalar fn_total_contratos_arrendador (total de contratos por arrendador).
-- ------------------------------------------------------------
-- print dbo.fn_total_contratos_arrendador(4);
-- select id_arrendador, count(*) as total_contratos
-- from contrato
-- group by id_arrendador
-- order by id_arrendador;

-- ------------------------------------------------------------
-- CONSULTA 8: Uso de la función de tabla fn_viviendas_por_ubicacion (viviendas en una zona).
-- ------------------------------------------------------------
-- select * from dbo.fn_viviendas_por_ubicacion('San Miguel')
-- order by precio_mensual;

-- ------------------------------------------------------------
-- CONSULTA 9: Uso de fn_estadisticas_universidad (universidades con más de 2 estudiantes).
-- ------------------------------------------------------------
-- select * from dbo.fn_estadisticas_universidad()
-- where total_estudiantes > 2
-- order by total_estudiantes desc;

-- ------------------------------------------------------------
-- CONSULTA 10: Uso de fn_ingreso_promedio_arrendador (primeros 10 arrendadores).
-- ------------------------------------------------------------
-- select a.nombre_arrendador, dbo.fn_ingreso_promedio_arrendador(a.id_arrendador) as ingreso_promedio
-- from arrendador a
-- where a.id_arrendador <= 10
-- order by ingreso_promedio desc;

-- ------------------------------------------------------------
-- CONSULTA 11: Uso de fn_viviendas_sobre_promedio filtrando por 3 o más cuartos.
-- ------------------------------------------------------------
-- select * from dbo.fn_viviendas_sobre_promedio()
-- where cantidad_cuarto >= 3
-- order by monto desc;

-- ------------------------------------------------------------
-- CONSULTA 12: Uso de fn_porcentaje_ocupacion para arrendadores (id <= 15).
-- ------------------------------------------------------------
-- select a.nombre_arrendador,
--        dbo.fn_total_contratos_arrendador(a.id_arrendador) as contratos,
--        dbo.fn_porcentaje_ocupacion(a.id_arrendador) as porcentaje_ocupacion
-- from arrendador a
-- where a.id_arrendador <= 15
-- order by porcentaje_ocupacion desc;

-- ------------------------------------------------------------
-- CONSULTA 13: Uso de fn_arrendadores_ocupacion con porcentaje mínimo 80.
-- ------------------------------------------------------------
-- select * from dbo.fn_arrendadores_ocupacion(80)
-- order by ingreso_mensual desc;

-- ------------------------------------------------------------
-- CONSULTA 14: Ejecuta sp_reporte_pagos_metodo (reporte de pagos por método).
-- ------------------------------------------------------------
-- exec sp_reporte_pagos_metodo;

-- ------------------------------------------------------------
-- CONSULTA 15: Ejecuta sp_reporte_arrendadores con porcentaje mínimo 60.
-- ------------------------------------------------------------
-- exec sp_reporte_arrendadores 60;

-- ------------------------------------------------------------
-- CONSULTA 16: Verificar el contenido de auditoria_contratos (poblada por trigger tr_registrar_contrato).
-- ------------------------------------------------------------
-- select * from auditoria_contratos
-- order by fecha_registro desc;

-- ------------------------------------------------------------
-- CONSULTA 17: Verificar el contenido de historial_precios (poblada por trigger tr_cambio_precio).
-- ------------------------------------------------------------
-- select * from historial_precios
-- order by fecha_cambio desc;

-- ------------------------------------------------------------
-- CONSULTA 18a: Análisis de reseñas por arrendador (total y valoración promedio).
-- ------------------------------------------------------------
-- select a.nombre_arrendador,
--        count(r.id_reseña) as total_reseñas,
--        avg(r.valoracion) as valoracion_promedio
-- from arrendador a
-- join reseña r on a.id_arrendador = r.id_arrendador
-- group by a.nombre_arrendador
-- having count(r.id_reseña) > 0
-- order by valoracion_promedio desc;

-- ------------------------------------------------------------
-- CONSULTA 18b: Distribución de estudiantes según tipo de beca/descuento, agrupada por universidad.
-- ------------------------------------------------------------
-- select u.nombre_institucion, d.tipo_descuento,
--        count(un.codigo_universitario) as cantidad_estudiantes
-- from universidad u
-- join universitario un on u.id_universidad = un.id_universidad
-- join descuento d on un.id_descuento = d.id_descuento
-- group by u.nombre_institucion, d.tipo_descuento
-- order by u.nombre_institucion, cantidad_estudiantes desc;

-- ============================================================
-- FIN DEL SCRIPT InkaRoom_Final.sql
-- ============================================================
