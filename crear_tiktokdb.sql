USE tiktokdb;

-- Usuarios
DROP TABLE IF EXISTS Seguidores;
DROP TABLE IF EXISTS Likes;
DROP TABLE IF EXISTS Comentarios;
DROP TABLE IF EXISTS Videos;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre_usuario VARCHAR(50) NOT NULL,
  correo VARCHAR(100) NOT NULL UNIQUE,
  fecha_registro DATE NOT NULL,
  pais_origen VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Videos
CREATE TABLE Videos (
  id_video INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  titulo VARCHAR(100) NOT NULL,
  descripcion TEXT,
  fecha_publicacion DATE NOT NULL,
  duracion_segundos INT NOT NULL,
  CONSTRAINT fk_videos_usuario
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Comentarios
CREATE TABLE Comentarios (
  id_comentario INT AUTO_INCREMENT PRIMARY KEY,
  id_video INT NOT NULL,
  id_usuario INT NOT NULL,
  texto TEXT NOT NULL,
  fecha_comentario DATE NOT NULL,
  CONSTRAINT fk_comentarios_video
    FOREIGN KEY (id_video) REFERENCES Videos(id_video)
    ON DELETE CASCADE,
  CONSTRAINT fk_comentarios_usuario
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Likes
CREATE TABLE Likes (
  id_like INT AUTO_INCREMENT PRIMARY KEY,
  id_video INT NOT NULL,
  id_usuario INT NOT NULL,
  fecha_like DATE NOT NULL,
  CONSTRAINT fk_likes_video
    FOREIGN KEY (id_video) REFERENCES Videos(id_video)
    ON DELETE CASCADE,
  CONSTRAINT fk_likes_usuario
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
    ON DELETE CASCADE,
  CONSTRAINT uq_like_unico UNIQUE (id_video, id_usuario) -- evita likes duplicados al mismo video
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Seguidores
CREATE TABLE Seguidores (
  id_seguidor INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario_seguidor INT NOT NULL,
  id_usuario_seguido INT NOT NULL,
  fecha_seguimiento DATE NOT NULL,
  CONSTRAINT fk_seg_seguidor
    FOREIGN KEY (id_usuario_seguidor) REFERENCES Usuarios(id_usuario)
    ON DELETE CASCADE,
  CONSTRAINT fk_seg_seguido
    FOREIGN KEY (id_usuario_seguido) REFERENCES Usuarios(id_usuario)
    ON DELETE CASCADE,
  CONSTRAINT chk_seguirse CHECK (id_usuario_seguidor <> id_usuario_seguido),
  CONSTRAINT uq_seguimiento_unico UNIQUE (id_usuario_seguidor, id_usuario_seguido) -- evita duplicados
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
