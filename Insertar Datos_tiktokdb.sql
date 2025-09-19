-- Usuarios
INSERT INTO Usuarios (nombre_usuario, correo, fecha_registro, pais_origen) VALUES
('diego22', 'diego22@mail.com', '2024-01-10', 'España'),
('ana_love', 'ana@mail.com', '2024-02-12', 'México'),
('carlos_music', 'carlos@mail.com', '2024-03-05', 'Colombia'),
('lucia_fit', 'lucia@mail.com', '2024-04-20', 'Argentina');

-- Videos
INSERT INTO Videos (id_usuario, titulo, descripcion, fecha_publicacion, duracion_segundos) VALUES
((SELECT id_usuario FROM Usuarios WHERE correo='diego22@mail.com'), 'Primer vlog', 'Mi primer video en TikTok', '2024-01-15', 45),
((SELECT id_usuario FROM Usuarios WHERE correo='ana@mail.com'), 'Receta rápida', 'Cómo hacer tacos en 1 minuto', '2024-02-14', 60),
((SELECT id_usuario FROM Usuarios WHERE correo='carlos@mail.com'), 'Canción nueva', 'Mi nueva canción de guitarra', '2024-03-10', 120);

-- Comentarios
INSERT INTO Comentarios (id_video, id_usuario, texto, fecha_comentario) VALUES
( (SELECT id_video FROM Videos WHERE titulo='Primer vlog'),
  (SELECT id_usuario FROM Usuarios WHERE correo='ana@mail.com'),
  '¡Qué buen video!', '2024-01-16'),
( (SELECT id_video FROM Videos WHERE titulo='Receta rápida'),
  (SELECT id_usuario FROM Usuarios WHERE correo='diego22@mail.com'),
  'Me encantó la receta', '2024-02-15'),
( (SELECT id_video FROM Videos WHERE titulo='Canción nueva'),
  (SELECT id_usuario FROM Usuarios WHERE correo='lucia@mail.com'),
  'Tocas genial la guitarra!', '2024-03-11');

-- Likes
INSERT INTO Likes (id_video, id_usuario, fecha_like) VALUES
( (SELECT id_video FROM Videos WHERE titulo='Primer vlog'),
  (SELECT id_usuario FROM Usuarios WHERE correo='carlos@mail.com'),
  '2024-01-16'),
( (SELECT id_video FROM Videos WHERE titulo='Receta rápida'),
  (SELECT id_usuario FROM Usuarios WHERE correo='lucia@mail.com'),
  '2024-02-15'),
( (SELECT id_video FROM Videos WHERE titulo='Canción nueva'),
  (SELECT id_usuario FROM Usuarios WHERE correo='diego22@mail.com'),
  '2024-03-11'),
( (SELECT id_video FROM Videos WHERE titulo='Canción nueva'),
  (SELECT id_usuario FROM Usuarios WHERE correo='ana@mail.com'),
  '2024-03-12');

-- Seguidores
INSERT INTO Seguidores (id_usuario_seguidor, id_usuario_seguido, fecha_seguimiento) VALUES
( (SELECT id_usuario FROM Usuarios WHERE correo='diego22@mail.com'),
  (SELECT id_usuario FROM Usuarios WHERE correo='ana@mail.com'),
  '2024-02-01'),
( (SELECT id_usuario FROM Usuarios WHERE correo='ana@mail.com'),
  (SELECT id_usuario FROM Usuarios WHERE correo='carlos@mail.com'),
  '2024-03-01'),
( (SELECT id_usuario FROM Usuarios WHERE correo='carlos@mail.com'),
  (SELECT id_usuario FROM Usuarios WHERE correo='lucia@mail.com'),
  '2024-04-01'),
( (SELECT id_usuario FROM Usuarios WHERE correo='lucia@mail.com'),
  (SELECT id_usuario FROM Usuarios WHERE correo='diego22@mail.com'),
  '2024-05-01');
