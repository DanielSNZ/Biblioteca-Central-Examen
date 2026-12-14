-- Secuencia para generar los ID de los prestamos
CREATE SEQUENCE seq_prestamo
START WITH 1
INCREMENT BY 1;

-- Trigger para actualizar la disponibilidad del libro
CREATE OR REPLACE TRIGGER trg_prestamo_libro
AFTER INSERT ON prestamo
FOR EACH ROW
BEGIN
    UPDATE libro
    SET disponible = 'NO'
    WHERE id_libro = :NEW.id_libro;
END;
/