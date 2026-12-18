-- Las nueve agencias
-- Encargo 2 de Solvega Energía · bigdatastack.dev
-- tabla contratos = datos/contratos_e1.parquet
-- Ejecútalo desde la carpeta del proyecto: python ejecutar_sql.py encargo-02-un-total-impecable-antes-de-pagar/01-las-nueve-agencias.sql

SELECT agencia, COUNT(*) AS contratos FROM contratos WHERE canal = 'agentes' AND fecha_firma >= '2027-02-01' AND fecha_firma < '2027-03-01' GROUP BY agencia ORDER BY agencia;
