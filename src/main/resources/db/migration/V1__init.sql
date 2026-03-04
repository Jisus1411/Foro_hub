CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    login VARCHAR(100) UNIQUE NOT NULL,
    clave VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE topicos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(255) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha_creacion DATETIME,
    status VARCHAR(20),
    curso VARCHAR(100),
    autor_id BIGINT,
    CONSTRAINT fk_topico_usuario FOREIGN KEY (autor_id) REFERENCES usuarios(id),
    UNIQUE (titulo, mensaje)
);

CREATE TABLE respuestas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    mensaje TEXT,
    fecha_creacion DATETIME,
    solucion BOOLEAN,
    topico_id BIGINT,
    autor_id BIGINT,
    CONSTRAINT fk_respuesta_topico FOREIGN KEY (topico_id) REFERENCES topicos(id),
    CONSTRAINT fk_respuesta_usuario FOREIGN KEY (autor_id) REFERENCES usuarios(id)
);