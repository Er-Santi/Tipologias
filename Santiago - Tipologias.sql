-- Crear la base de datos
CREATE DATABASE DB_USAT1;
USE DB_USAT1;
-- Crear la tabla estudiantes
CREATE TABLE IF NOT EXISTS tipologias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    razon VARCHAR(255) NOT NULL
);

-- Procedimiento para mostrar todas las tipologias
DROP PROCEDURE IF EXISTS refrescarTipologias;
DELIMITER $$
CREATE PROCEDURE refrescarTipologias()
BEGIN
    SELECT * FROM tipologias;
END $$
DELIMITER ;

-- Procedimiento para agregar una tipologia
DROP PROCEDURE IF EXISTS agregarTipologia;
DELIMITER $$
CREATE PROCEDURE agregarTipologia (
    IN e TINYINT(1),
    IN r VARCHAR(255)
)
BEGIN
    INSERT INTO tipologias (estado, razon)
    VALUES (e, r);
END $$
DELIMITER ;

-- Procedimiento para eliminar una tipologia por id
DROP PROCEDURE IF EXISTS eliminarTipologia;
DELIMITER $$
CREATE PROCEDURE eliminarTipologia (
    IN idTip INT
)
BEGIN
    DELETE FROM tipologias WHERE id = idTip;
END $$
DELIMITER ;

-- Procedimiento para actualizar una tipologia por id
DROP PROCEDURE IF EXISTS actualizarTipologia;
DELIMITER $$
CREATE PROCEDURE actualizarTipologia (
    IN e TINYINT(1),
    IN r VARCHAR(255),
    IN idTip INT
)
BEGIN
    UPDATE tipologias
    SET estado = e,
        razon = r
    WHERE id = idTip;
END $$
DELIMITER ;