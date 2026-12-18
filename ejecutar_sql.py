"""Ejecuta un .sql de este proyecto con DuckDB sobre los ficheros de datos/.

Uso, desde la carpeta del proyecto:

    pip install -r requirements.txt
    python ejecutar_sql.py encargo-01-.../01-....sql

La cabecera de cada .sql dice de qué fichero sale cada tabla:

    -- tabla pedidos = datos/pedidos.parquet
"""
import re
import sys
from pathlib import Path

import duckdb


def main() -> None:
    if len(sys.argv) != 2:
        print(__doc__)
        sys.exit(1)
    ruta = Path(sys.argv[1])
    sql = ruta.read_text(encoding="utf-8")
    if re.search(r"^--\s*Necesita PostgreSQL", sql, re.M):
        sys.exit("Este ejercicio es de PostgreSQL: lee su cabecera para ejecutarlo.")
    con = duckdb.connect()
    for tabla, fichero in re.findall(r"^--\s*tabla\s+(\w+)\s*=\s*(\S+)\s*$", sql, re.M):
        if not Path(fichero).exists():
            sys.exit(f"Falta {fichero}. Ejecuta el script desde la carpeta del proyecto.")
        con.execute(f"CREATE TABLE {tabla} AS SELECT * FROM '{fichero}'")
    resultado = con.sql(sql)
    if resultado is not None:
        resultado.show(max_rows=50)


if __name__ == "__main__":
    main()
