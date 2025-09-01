-- DDL (PostgreSQL) para o case de drones
CREATE TABLE drones (
  drone_id       INT PRIMARY KEY,
  modelo         TEXT NOT NULL,
  capacidade_kg  NUMERIC(5,2) NOT NULL,
  autonomia_km   NUMERIC(6,2) NOT NULL,
  status         TEXT CHECK (status IN ('disponivel','em_voo','em_manutencao')) NOT NULL,
  bateria_pct    NUMERIC(5,2) NOT NULL DEFAULT 100,
  km_total       NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE entregas (
  entrega_id     INT PRIMARY KEY,
  peso_kg        NUMERIC(6,2) NOT NULL,
  destino_lat    NUMERIC(9,6) NOT NULL,
  destino_lon    NUMERIC(9,6) NOT NULL,
  prioridade     INT CHECK (prioridade BETWEEN 1 AND 3) NOT NULL,
  status         TEXT CHECK (status IN ('pendente','alocada','entregue','cancelada')) NOT NULL,
  data_criacao   TIMESTAMP NOT NULL,
  sla_cumprido   BOOLEAN
);

CREATE TABLE voos (
  voo_id         SERIAL PRIMARY KEY,
  drone_id       INT REFERENCES drones(drone_id),
  entrega_id     INT REFERENCES entregas(entrega_id),
  distancia_km   NUMERIC(8,2) NOT NULL,
  status         TEXT CHECK (status IN ('em_progresso','concluido','falhou')) NOT NULL,
  inicio_utc     TIMESTAMP NOT NULL,
  fim_utc        TIMESTAMP
);

-- Consultas úteis (exemplos)
-- Utilização por drone
SELECT drone_id, COUNT(*) AS qtd_voos, SUM(distancia_km) AS km, AVG(EXTRACT(EPOCH FROM (fim_utc - inicio_utc))/60) AS duracao_media_min
FROM voos
WHERE status='concluido'
GROUP BY drone_id
ORDER BY km DESC;

-- SLA geral
SELECT ROUND(100.0 * AVG(CASE WHEN sla_cumprido THEN 1 ELSE 0 END), 2) AS sla_pct
FROM entregas WHERE status='entregue';
