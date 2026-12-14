-- Procedimiento para registrar prestamos
CREATE OR REPLACE PROCEDURE registrar_prestamo (
    p_id_usuario IN NUMBER,
    p_id_libro IN NUMBER
)
IS
    v_disponible VARCHAR2(2);
    v_usuario NUMBER;
    e_libro_no_disponible EXCEPTION;
BEGIN
    SELECT id_usuario INTO v_usuario
    FROM usuario
    WHERE id_usuario = p_id_usuario;

    SELECT disponible INTO v_disponible
    FROM libro
    WHERE id_libro = p_id_libro
    FOR UPDATE;

    IF v_disponible = 'NO' THEN
        RAISE e_libro_no_disponible;
    END IF;

    INSERT INTO prestamo VALUES (
        seq_prestamo.NEXTVAL,
        p_id_usuario,
        p_id_libro,
        SYSDATE,
        SYSDATE + 7
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Usuario o libro no existe');

    WHEN e_libro_no_disponible THEN
        RAISE_APPLICATION_ERROR(-20002,
            'El libro no esta disponible');
END;
/

-- Funcion para calcular multas
CREATE OR REPLACE FUNCTION calcular_multa (
    p_id_prestamo IN NUMBER
)
RETURN NUMBER
IS
    v_fecha DATE;
    v_dias NUMBER;
BEGIN
    SELECT fecha_devolucion INTO v_fecha
    FROM prestamo
    WHERE id_prestamo = p_id_prestamo;

    v_dias := GREATEST(0, TRUNC(SYSDATE) - TRUNC(v_fecha));

    RETURN v_dias * 500;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
END;
/

SHOW ERRORS PROCEDURE registrar_prestamo;
SHOW ERRORS FUNCTION calcular_multa;