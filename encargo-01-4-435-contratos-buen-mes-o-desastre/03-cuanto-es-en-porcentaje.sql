-- Cuánto es en porcentaje
-- Encargo 1 de Solvega Energía · bigdatastack.dev
-- tabla contratos = datos/contratos_e1.parquet
-- Ejecútalo desde la carpeta del proyecto: python ejecutar_sql.py encargo-01-4-435-contratos-buen-mes-o-desastre/03-cuanto-es-en-porcentaje.sql

SELECT ROUND(100.0 * (4435 - 5040) / 5040, 1) AS variacion;
