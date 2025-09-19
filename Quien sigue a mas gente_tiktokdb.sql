SELECT 
  u.nombre_usuario,
  COUNT(s.id_seguidor) AS total_que_sigue
FROM Usuarios u
LEFT JOIN Seguidores s ON u.id_usuario = s.id_usuario_seguidor
GROUP BY u.id_usuario, u.nombre_usuario
ORDER BY total_que_sigue DESC;
