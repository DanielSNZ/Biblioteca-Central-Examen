SET SERVEROUTPUT ON;

DECLARE
    -- VARRAY de libros prioritarios
    TYPE t_libros_varray IS VARRAY(5) OF NUMBER;
    v_prioritarios t_libros_varray := t_libros_varray(1, 2, 3);

    -- RECORD para almacenar resultados
    TYPE t_resultado_rec IS RECORD (
        nombre_usuario VARCHAR2(100),
        titulo_libro VARCHAR2(150),
        dias_atraso NUMBER,
        multa NUMBER
    );

    v_resultado t_resultado_rec;

    -- Cursor sin parametros
    CURSOR c_usuarios IS
        SELECT id_usuario, nombre
        FROM usuario;

    -- Cursor con parametros
    CURSOR c_prestamos(p_id_usuario NUMBER) IS
        SELECT p.id_prestamo, l.titulo, p.fecha_devolucion
        FROM prestamo p
        JOIN libro l ON p.id_libro = l.id_libro
        WHERE p.id_usuario = p_id_usuario;

BEGIN
    DBMS_OUTPUT.PUT_LINE('LIBROS PRIORITARIOS');

    FOR i IN 1..v_prioritarios.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('ID Libro: ' || v_prioritarios(i));
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('REPORTE DE PRESTAMOS');

    -- Cursores anidados
    FOR u IN c_usuarios LOOP
        DBMS_OUTPUT.PUT_LINE('Usuario: ' || u.nombre);

        FOR p IN c_prestamos(u.id_usuario) LOOP

            v_resultado.nombre_usuario := u.nombre;
            v_resultado.titulo_libro := p.titulo;

            v_resultado.dias_atraso :=
                GREATEST(0, TRUNC(SYSDATE) -
                TRUNC(p.fecha_devolucion));

            v_resultado.multa :=
                pkg_biblioteca.obtener_multa(p.id_prestamo);

            DBMS_OUTPUT.PUT_LINE(
                'Libro: ' || v_resultado.titulo_libro ||
                ' | Atraso: ' || v_resultado.dias_atraso ||
                ' | Multa: $' || v_resultado.multa
            );

        END LOOP;
    END LOOP;
END;
/