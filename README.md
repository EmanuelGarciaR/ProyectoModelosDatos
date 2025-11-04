# Sistema de Gestión de Base de Datos

Este proyecto implementa un modelo de datos completo para un sistema de gestión de usuarios, eventos, chats y notificaciones. Utiliza PostgreSQL (Neon) como base de datos y automatiza procesos mediante triggers y funciones PL/pgSQL.


## Integrantes:
Mariana Lopera Correa

Emanuel García Rios

Santiago Machado Serna

Juan José Becerra


## 📋 Descripción del Proyecto

El sistema gestiona las siguientes entidades principales:

- **Roles y Usuarios**: Sistema de roles con usuarios asociados
- **Eventos**: Gestión de eventos con fechas de inicio y fin
- **Chats y Mensajes**: Sistema de chat con soporte para chatbot y mensajes de usuario
- **Notificaciones**: Sistema automático de notificaciones para usuarios
- **Escalamientos**: Gestión automática de escalamientos basados en feedback

### 🔧 Funcionalidades Automáticas (Triggers)

El proyecto incluye tres triggers que automatizan procesos importantes:

1. **Notificación de Eventos**: Crea automáticamente notificaciones para todos los usuarios cuando se inserta un nuevo evento
2. **Escalamiento Automático**: Detecta feedback negativo en chats y crea escalamientos automáticamente
3. **Relación Usuario-Evento**: Crea relaciones automáticas entre usuarios y eventos cuando se generan notificaciones

## 🚀 Requisitos Previos

- Python 3.7 o superior
- Cuenta en [Neon](https://neon.tech) (PostgreSQL serverless) o acceso a una base de datos PostgreSQL
- Pip (gestor de paquetes de Python)

## 📦 Instalación

1. **Clonar o descargar el repositorio**

2. **Instalar las dependencias**:
   ```bash
   pip install -r requirements.txt
   ```

3. **Configurar variables de entorno**:
   
   Crea un archivo `.env` en la raíz del proyecto con las siguientes variables:
   ```env
   PGHOST=tu-host.neon.tech
   PGDATABASE=tu-base-de-datos
   PGUSER=tu-usuario
   PGPASSWORD=tu-contraseña
   PGPORT=5432
   PGSSLMODE=require
   ```

   > **Nota**: Este archivo contiene información sensible y no debe subirse a control de versiones (ya está en `.gitignore`).

## ▶️ Ejecución

Para ejecutar el proyecto y configurar la base de datos:

```bash
python main.py
```

### ¿Qué hace `main.py`?

El script ejecuta los siguientes pasos en orden:

1. **Crea las tablas base** (`crear_tablas.sql`)
   - Roles, Usuario, Evento, Chat, Mensaje, Escalamiento, Notificacion, UsuarioEvento

2. **Ejecuta los triggers** (carpeta `triggers/`)
   - `enviar_notificacion.sql`
   - `escalar_comentario_negativo.sql`
   - `relacion_usuario_evento.sql`

3. **Inserta datos de prueba** (`datos_prueba.sql`)
   - Roles, usuarios de ejemplo, eventos, chats y mensajes de prueba

### Salida Esperada

Si todo funciona correctamente, verás:

```
✅ Ejecutado: crear_tablas.sql
✅ Ejecutado: triggers/enviar_notificacion.sql
✅ Ejecutado: triggers/escalar_comentario_negativo.sql
✅ Ejecutado: triggers/relacion_usuario_evento.sql
✅ Ejecutado: datos_prueba.sql

🎉 Base de datos configurada correctamente en Neon.
🔒 Conexión cerrada.
```

## 📁 Estructura del Proyecto

```
EntregaModeloDatos/
│
├── main.py                      # Script principal de ejecución
├── crear_tablas.sql            # Definición de todas las tablas
├── datos_prueba.sql            # Datos de ejemplo para pruebas
├── requirements.txt             # Dependencias del proyecto
├── .env                        # Variables de entorno (no se sube a Git)
├── .gitignore                  # Archivos ignorados por Git
│
└── triggers/                   # Triggers y funciones PL/pgSQL
    ├── enviar_notificacion.sql
    ├── escalar_comentario_negativo.sql
    └── relacion_usuario_evento.sql
```

## 🔒 Seguridad

- **Nunca subas el archivo `.env` a control de versiones**
- El archivo `.gitignore` ya está configurado para ignorarlo
- Asegúrate de mantener tus credenciales de base de datos seguras


## 📝 Notas Adicionales

- Si las tablas ya existen en la base de datos, el script mostrará un error. Puedes eliminarlas manualmente o modificar `crear_tablas.sql` para usar `DROP TABLE IF EXISTS` antes de crear las tablas.
- Los datos de prueba son opcionales. Si no quieres insertarlos, simplemente elimina o renombra el archivo `datos_prueba.sql`.



**Desarrollado para el proyecto final de modelos de datos**

