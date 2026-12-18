-- Los agentes en febrero
-- Encargo 1 de Solvega Energía · bigdatastack.dev
-- tabla contratos = datos/contratos_e1.parquet
-- Ejecútalo desde la carpeta del proyecto: python ejecutar_sql.py encargo-01-4-435-contratos-buen-mes-o-desastre/07-los-agentes-en-febrero.sql

SELECT COUNT(*) AS agentes FROM contratos WHERE canal = 'agentes' AND fecha_firma >= '2027-02-01' AND fecha_firma < '2027-03-01';
