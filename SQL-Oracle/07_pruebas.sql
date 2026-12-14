-- Registrar un prestamo mediante el package
BEGIN
    pkg_biblioteca.crear_prestamo(1, 1);
    COMMIT;
END;
/

-- Consultar los prestamos
SELECT * FROM prestamo;

-- Comprobar la disponibilidad del libro
SELECT * FROM libro;

-- Calcular la multa
SELECT id_prestamo,
       pkg_biblioteca.obtener_multa(id_prestamo) AS multa
FROM prestamo;