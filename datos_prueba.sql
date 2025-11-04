-- =========================================
-- DATOS DE PRUEBA
-- =========================================

-- Insertar Roles
INSERT INTO Roles (rol, descripcion) VALUES
('Administrador', 'Usuario con permisos completos del sistema'),
('Usuario', 'Usuario estándar del sistema'),
('Moderador', 'Usuario con permisos de moderación');

-- Insertar Usuarios
INSERT INTO Usuario (nombre, email, rol_id) VALUES
('Juan Pérez', 'juan.perez@example.com', 1),
('María García', 'maria.garcia@example.com', 2),
('Carlos López', 'carlos.lopez@example.com', 2),
('Ana Martínez', 'ana.martinez@example.com', 3),
('Pedro Sánchez', 'pedro.sanchez@example.com', 2);

-- Insertar Eventos
INSERT INTO Evento (tipo, descripcion, fecha_inicio, fecha_fin) VALUES
('Conferencia', 'Conferencia anual de tecnología', '2024-06-15 10:00:00', '2024-06-15 18:00:00'),
('Workshop', 'Taller de desarrollo web', '2024-06-20 14:00:00', '2024-06-20 17:00:00'),
('Webinar', 'Webinar sobre bases de datos', '2024-07-01 16:00:00', '2024-07-01 17:30:00'),
('Seminario', 'Seminario de inteligencia artificial', '2024-07-10 09:00:00', '2024-07-10 13:00:00');

-- Insertar Chats
INSERT INTO Chat (id_usuario, fecha_inicio, comentario_feedback) VALUES
(1, '2024-06-10 10:30:00', NULL),
(2, '2024-06-11 14:20:00', 'Muy buena atención'),
(3, '2024-06-12 09:15:00', NULL),
(4, '2024-06-13 16:45:00', 'Excelente servicio'),
(2, '2024-06-14 11:00:00', NULL);

-- Insertar Mensajes
INSERT INTO Mensaje (id_chat, chatbot, contenido, timestamp) VALUES
(1, FALSE, 'Hola, necesito ayuda con mi cuenta', '2024-06-10 10:30:00'),
(1, TRUE, 'Hola, ¿en qué puedo ayudarte?', '2024-06-10 10:30:15'),
(1, FALSE, 'No puedo iniciar sesión', '2024-06-10 10:31:00'),
(1, TRUE, 'Voy a escalar tu caso a un agente', '2024-06-10 10:31:30'),
(2, FALSE, 'Quiero información sobre los eventos', '2024-06-11 14:20:00'),
(2, TRUE, 'Tenemos varios eventos disponibles', '2024-06-11 14:20:20'),
(3, FALSE, 'Problema con mi notificación', '2024-06-12 09:15:00'),
(3, TRUE, 'Puedes revisar tu configuración', '2024-06-12 09:15:30');

-- Insertar Escalamientos (solo algunos chats tienen escalamiento)
INSERT INTO Escalamiento (id_chat, id_usuario, titulo, descripcion, fecha_asignada, creada_por) VALUES
(1, 1, 'Problema de inicio de sesión', 'Usuario no puede iniciar sesión con sus credenciales', '2024-06-10 10:32:00', 'Sistema'),
(3, 3, 'Problema con notificaciones', 'Usuario reporta que no recibe notificaciones', '2024-06-12 09:16:00', 'Sistema');

-- Notificaciones se crearán automáticamente por los triggers cuando se inserten eventos
-- Pero podemos insertar algunas manualmente si queremos
INSERT INTO Notificacion (id_usuario, id_evento, mensaje, leido) VALUES
(1, 1, 'Recordatorio: Conferencia anual de tecnología mañana', FALSE),
(2, 1, 'Recordatorio: Conferencia anual de tecnología mañana', TRUE),
(3, 2, 'Recordatorio: Taller de desarrollo web en 2 días', FALSE);

