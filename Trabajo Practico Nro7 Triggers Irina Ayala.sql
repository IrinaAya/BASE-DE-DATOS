-- Trabajo Practico Nro 7 Triggers  
-- Irina Ayala
-- base de datos
CREATE DATABASE testDisparador;
USE testDisparador;
CREATE TABLE alumnos (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT, 
    nombre VARCHAR(50) ,
    apellido VARCHAR(50) ,
    nota DECIMAL(4,2)
);

-- Desarrollo:
-- Trigger 1: 
DELIMITER //
CREATE TRIGGER trigger_check_nota_before_insert
BEFORE INSERT ON alumnos
FOR EACH ROW
BEGIN
    IF NEW.nota < 0 THEN
        SET NEW.nota = 0;
    ELSEIF NEW.nota > 10 THEN
        SET NEW.nota = 10;
    END IF;
END;
DELIMITER ;
-- Trigger 2:
DELIMITER //
CREATE TRIGGER trigger_check_nota_before_update
BEFORE UPDATE ON alumnos
FOR EACH ROW
BEGIN
    IF NEW.nota < 0 THEN
        SET NEW.nota = 0;
    ELSEIF NEW.nota > 10 THEN
        SET NEW.nota = 10;
    END IF;
END;
DELIMITER ;

INSERT INTO alumnos (nombre, apellido, nota) VALUES ('Ana', 'Perez', 7.5);
INSERT INTO alumnos (nombre, apellido, nota) VALUES ('Beto', 'Gomez', -3.0);
INSERT INTO alumnos (nombre, apellido, nota) VALUES ('Carla', 'Lopez', 15.0);

SELECT * FROM ALUMNOS;