-- Ejercicios TP1 Diseño de Base de Datos:
-- 1: a) Determinar las entidades relevantes al Sistema.
-- Las entidades son:
-- ModeloTelevisor,Pieza,Importador,Factura,Operario,Hoja de Confección,MapaArmado
-- 2: b) Determinar los atributos de cada entidad.
-- Televisor:id_televisor (PK),modelonombre_modelo
-- Pieza:id_pieza(PK),nombre_pieza,tipo_origen,
-- Importador:id_importador (PK),nombre_importador,contacto
-- Factura: nro_factura (PK),fecha,monto_total,id_importador(FK)
-- Operario:legajo_operario (PK),nombre,apellido,puesto
-- Hoja de Confección:id_hoja(PK),fecha,cantidad_fabricada,legajo_operario (FK),id_pieza (FK),
-- Mapa de Armado:id_mapa (PK)nombre_mapa,Id_televisor (FK),id_pieza (FK),ubicacion_pieza,orden_pieza
-- 3: c) Confeccionar el Diagrama de Entidad Relación (DER), junto al Diccionario de Datos
-- falta hacer
-- 4: d) Realizar el Diagrama de Tablas e implementar en código SQL la Base de Datos
-- Creación de la tabla para los importadores
drop database if exists tp1;
create database tp1;
use tp1;
CREATE TABLE Importador (
    id_importador INT PRIMARY KEY,
    nombre_importador VARCHAR(100) NOT NULL,
    contacto VARCHAR(255)
);

CREATE TABLE Factura (
    nro_factura INT PRIMARY KEY,
    fecha DATE NOT NULL,
    monto_total DECIMAL(10, 2),
    id_importador INT,
    FOREIGN KEY (id_importador) REFERENCES Importador(id_importador)
);

CREATE TABLE Pieza (
    id_pieza INT PRIMARY KEY,
    nombre_pieza VARCHAR(100) NOT NULL,
    origen VARCHAR(50) CHECK (origen IN ('comprada', 'fabricada'))
);

CREATE TABLE Factura_Pieza (
    nro_factura INT,
    id_pieza INT,
    PRIMARY KEY (nro_factura, id_pieza),
    FOREIGN KEY (nro_factura) REFERENCES Factura(nro_factura),
    FOREIGN KEY (id_pieza) REFERENCES Pieza(id_pieza)
);

CREATE TABLE Operario (
    legajo_operario INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    puesto VARCHAR(100)
);

CREATE TABLE Hoja_Confeccion (
    id_hoja INT PRIMARY KEY,
    fecha DATE NOT NULL,
    cantidad_fabricada INT NOT NULL,
    legajo_operario INT,
    id_pieza INT,
    FOREIGN KEY (legajo_operario) REFERENCES Operario(legajo_operario),
    FOREIGN KEY (id_pieza) REFERENCES Pieza(id_pieza)
);

CREATE TABLE Televisor (
    id_televisor INT PRIMARY KEY,
    modelo VARCHAR(100) NOT NULL,
    nombre_modelo VARCHAR(100)
);

CREATE TABLE Mapa_Armado (
    id_televisor INT,
    id_pieza INT,
    ubicacion_pieza VARCHAR(50),
    orden_pieza INT,
    PRIMARY KEY (id_televisor, id_pieza),
    FOREIGN KEY (id_televisor) REFERENCES Televisor(id_televisor),
    FOREIGN KEY (id_pieza) REFERENCES Pieza(id_pieza)
);
-- 5: e) Crear al menos 2 consultas relacionadas para poder probar la Base de Datos.
-- Consulta para ver qué piezas se compraron a un importador específico y en qué factura:
SELECT 
    F.nro_factura, 
    F.fecha, 
    P.nombre_pieza
FROM Factura F
JOIN Importador I ON F.id_importador = I.id_importador
JOIN Factura_Pieza FP ON F.nro_factura = FP.nro_factura
JOIN Pieza P ON FP.id_pieza = P.id_pieza
WHERE I.nombre_importador = 'Nombre del Importador';
-- Consulta para saber cuántas piezas de un tipo específico ha fabricado cada operario:
SELECT 
    O.nombre, 
    O.apellido,
    SUM(HC.cantidad_fabricada) AS total_fabricado
FROM Operario O
JOIN Hoja_Confeccion HC ON O.legajo_operario = HC.legajo_operario
JOIN Pieza P ON HC.id_pieza = P.id_pieza
WHERE P.nombre_pieza = 'Nombre de la Pieza'
GROUP BY O.legajo_operario;

