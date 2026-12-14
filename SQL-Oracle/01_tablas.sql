CREATE TABLE usuario (
    id_usuario NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    correo VARCHAR2(100) NOT NULL
);

CREATE TABLE libro (
    id_libro NUMBER PRIMARY KEY,
    titulo VARCHAR2(150) NOT NULL,
    autor VARCHAR2(100),
    disponible VARCHAR2(2) DEFAULT 'SI'
        CHECK (disponible IN ('SI', 'NO'))
);

CREATE TABLE prestamo (
    id_prestamo NUMBER PRIMARY KEY,
    id_usuario NUMBER NOT NULL,
    id_libro NUMBER NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);