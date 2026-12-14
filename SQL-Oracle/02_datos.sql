-- Registrar usuarios
INSERT INTO usuario VALUES (1, 'Ana Perez', 'ana@universidad.cl');
INSERT INTO usuario VALUES (2, 'Carlos Soto', 'carlos@universidad.cl');
INSERT INTO usuario VALUES (3, 'Maria Lopez', 'maria@universidad.cl');

-- Registrar libros
INSERT INTO libro VALUES (1, 'Introduccion a Bases de Datos', 'Autor A', 'SI');
INSERT INTO libro VALUES (2, 'Programacion Java', 'Autor B', 'SI');
INSERT INTO libro VALUES (3, 'Ingenieria de Software', 'Autor C', 'SI');

-- Guardar los cambios
COMMIT;



SELECT * FROM usuario;
SELECT * FROM libro;