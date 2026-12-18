-- Los agentes, un año antes
-- Encargo 1 de Solvega Energía · bigdatastack.dev
-- tabla contratos = datos/contratos_e1.parquet
-- Ejecútalo desde la carpeta del proyecto: python ejecutar_sql.py encargo-01-4-435-contratos-buen-mes-o-desastre/08-los-agentes-un-ano-antes.sql

SELECT COUNT(*) AS agentes FROM contratos WHERE canal = 'agentes' AND fecha_firma >= '2026-02-01' AND fecha_firma < '2026-03-01';
