--Crear un escalamiento automáticamente cuando un chat se cierra con comentario de feedback negativo

CREATE OR REPLACE FUNCTION escalar_chat_negativo()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.comentario_feedback ILIKE '%malo%' OR NEW.comentario_feedback ILIKE '%problema%' THEN
        INSERT INTO Escalamiento (id_chat, id_usuario, titulo, descripcion, creada_por)
        VALUES (NEW.id_chat, NEW.id_usuario, 'Escalamiento automático', 'Feedback negativo detectado', 'Sistema');
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_escalamiento_chat
AFTER UPDATE ON Chat
FOR EACH ROW
WHEN (NEW.comentario_feedback IS NOT NULL)
EXECUTE FUNCTION escalar_chat_negativo();
