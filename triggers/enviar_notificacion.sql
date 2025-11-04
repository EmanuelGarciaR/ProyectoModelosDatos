-- Función
-- Crear automáticamente una notificación cuando se inserta un nuevo evento

CREATE OR REPLACE FUNCTION notificar_nuevo_evento()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO Notificacion (id_usuario, id_evento, mensaje)
    SELECT id_usuario, NEW.id_evento, 
        CONCAT('Nuevo evento disponible: ', NEW.tipo)
    FROM Usuario;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger
CREATE TRIGGER trigger_notificar_evento
AFTER INSERT ON Evento
FOR EACH ROW
EXECUTE FUNCTION notificar_nuevo_evento();
