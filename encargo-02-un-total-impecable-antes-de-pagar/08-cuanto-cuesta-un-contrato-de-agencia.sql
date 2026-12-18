-- Cuánto cuesta un contrato de agencia
-- Encargo 2 de Solvega Energía · bigdatastack.dev
-- tabla contratos = datos/contratos_e1.parquet
-- Ejecútalo desde la carpeta del proyecto: python ejecutar_sql.py encargo-02-un-total-impecable-antes-de-pagar/08-cuanto-cuesta-un-contrato-de-agencia.sql

SELECT COUNT(*) AS contratos, ROUND(13100.0 / COUNT(*), 2) AS comision_media FROM contratos WHERE canal = 'agentes' AND fecha_firma >= '2027-02-01' AND fecha_firma < '2027-03-01';
