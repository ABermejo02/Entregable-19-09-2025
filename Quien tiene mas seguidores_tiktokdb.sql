SELECT 
  u.nombre_usuario,
  COUNT(s.id_seguidor) AS total_seguidores
FROM Usuarios u
LEFT JOIN Seguidores s ON u.id_usuario = s.id_usuario_seguido
GROUP BY u.id_usuario, u.nombre_usuario
ORDER BY total_seguidores DESC;
