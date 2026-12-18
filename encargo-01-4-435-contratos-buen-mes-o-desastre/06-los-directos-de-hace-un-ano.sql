-- Los directos de hace un año
-- Encargo 1 de Solvega Energía · bigdatastack.dev
-- tabla contratos = datos/contratos_e1.parquet
-- Ejecútalo desde la carpeta del proyecto: python ejecutar_sql.py encargo-01-4-435-contratos-buen-mes-o-desastre/06-los-directos-de-hace-un-ano.sql

SELECT COUNT(*) AS directos FROM contratos WHERE canal IN ('web', 'telefono') AND fecha_firma BETWEEN '2026-02-01' AND '2026-02-28';
