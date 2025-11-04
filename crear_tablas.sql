-- =========================================
-- CREACIÓN DE TABLAS BASE
-- =========================================

CREATE TABLE Roles (
    id SERIAL PRIMARY KEY,
    rol TEXT NOT NULL,
    descripcion TEXT
);

CREATE TABLE Usuario (
    id_usuario SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    rol_id INTEGER REFERENCES Roles(id) ON DELETE SET NULL
);

CREATE TABLE Evento (
    id_evento SERIAL PRIMARY KEY,
    tipo TEXT NOT NULL,
    descripcion TEXT,
    fecha_inicio TIMESTAMP,
    fecha_fin TIMESTAMP
);

CREATE TABLE Chat (
    id_chat SERIAL PRIMARY KEY,
    id_usuario INTEGER REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
    fecha_inicio TIMESTAMP DEFAULT NOW(),
    fecha_fin TIMESTAMP,
    comentario_feedback TEXT
);

CREATE TABLE Mensaje (
    id_mensaje SERIAL PRIMARY KEY,
    id_chat INTEGER REFERENCES Chat(id_chat) ON DELETE CASCADE,
    chatbot BOOLEAN DEFAULT FALSE,
    contenido TEXT,
    timestamp TIMESTAMP DEFAULT NOW()
);

CREATE TABLE Escalamiento (
    id_escalamiento SERIAL PRIMARY KEY,
    id_chat INTEGER REFERENCES Chat(id_chat) ON DELETE CASCADE,
    id_usuario INTEGER REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
    titulo TEXT,
    descripcion TEXT,
    fecha_asignada TIMESTAMP DEFAULT NOW(),
    fecha_resolucion TIMESTAMP,
    creada_por TEXT
);

CREATE TABLE Notificacion (
    id_notificacion SERIAL PRIMARY KEY,
    id_usuario INTEGER REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
    id_evento INTEGER REFERENCES Evento(id_evento) ON DELETE CASCADE,
    mensaje TEXT,
    fecha_envio TIMESTAMP DEFAULT NOW(),
    leido BOOLEAN DEFAULT FALSE
);

CREATE TABLE UsuarioEvento (
    id_usuario INTEGER REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
    id_evento INTEGER REFERENCES Evento(id_evento) ON DELETE CASCADE,
    notificado BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (id_usuario, id_evento)
);
