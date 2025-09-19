SELECT 
  u1.nombre_usuario AS seguidor,
  u2.nombre_usuario AS seguido,
  s.fecha_seguimiento
FROM Seguidores s
JOIN Usuarios u1 ON s.id_usuario_seguidor = u1.id_usuario
JOIN Usuarios u2 ON s.id_usuario_seguido   = u2.id_usuario;
