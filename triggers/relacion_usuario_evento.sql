--Crear una relación en UsuarioEvento automáticamente cuando se genera una notificación

CREATE OR REPLACE FUNCTION crear_usuario_evento()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO UsuarioEvento (id_usuario, id_evento, notificado)
    VALUES (NEW.id_usuario, NEW.id_evento, TRUE)
    ON CONFLICT (id_usuario, id_evento) DO NOTHING;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_usuario_evento
AFTER INSERT ON Notificacion
FOR EACH ROW
EXECUTE FUNCTION crear_usuario_evento();
