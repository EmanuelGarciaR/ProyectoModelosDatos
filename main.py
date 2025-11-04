import os
import psycopg2
from pathlib import Path
from dotenv import load_dotenv

# 1️⃣ Cargar variables de entorno
load_dotenv(".env")

# 2️⃣ Crear conexión a Neon
conn = psycopg2.connect(
    dbname=os.getenv("PGDATABASE"),
    user=os.getenv("PGUSER"),
    password=os.getenv("PGPASSWORD"),
    host=os.getenv("PGHOST"),
    port=os.getenv("PGPORT", "5432"),
    sslmode=os.getenv("PGSSLMODE", "require")
)
cursor = conn.cursor()

# 3️⃣ Función simple para ejecutar archivos SQL
def run_sql(file_path):
    with open(file_path, "r", encoding="utf-8") as f:
        sql = f.read()
        cursor.execute(sql)
        print(f"✅ Ejecutado: {file_path}")

# 4️⃣ Ejecutar scripts en orden
try:
    # Crear tablas
    run_sql("crear_tablas.sql")

    # Ejecutar triggers
    for script in sorted(Path("triggers").glob("*.sql")):
        run_sql(script)

    # Insertar datos de prueba si existe
    if Path("datos_prueba.sql").exists():
        run_sql("datos_prueba.sql")

    conn.commit()
    print("\n🎉 Base de datos configurada correctamente en Neon.")

except Exception as e:
    conn.rollback()
    print(f"\n❌ Error ejecutando scripts: {e}")

finally:
    cursor.close()
    conn.close()
    print("🔒 Conexión cerrada.")
