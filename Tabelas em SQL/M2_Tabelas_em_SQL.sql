-- Módulo 2 | SQL: Trabalhando com Tabelas
-- Resolução das Atividades

-- Query 1
SELECT id,
	idade,
	sexo,
	dependentes
FROM clientes;

-- Query 2
SELECT id,
	valor_transacoes_12m
FROM clientes
WHERE escolaridade = 'mestrado'
	and sexo = 'F';

-- Query 3
SELECT sexo,
	AVG(idade) AS "media_idade_por_sexo"
FROM clientes
GROUP BY sexo;

-- Query 4
SELECT *
FROM clientes;

-- Query 5
CREATE EXTERNAL TABLE clientes_part(
	id BIGINT,
	idade BIGINT,
	dependentes BIGINT,
	escolaridade STRING,
	tipo_cartao STRING,
	limite_credito DOUBLE,
	valor_transacoes_12m DOUBLE,
	qtd_transacoes_12m BIGINT
)
PARTITIONED BY (sexo string)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
	'separatorChar' = ',',
	'quoteChar' = '"',
	'escapeChar' = '\\'
)
STORED AS TEXTFILE
LOCATION 's3://bucket-alessandra-partitioned/';

MSCK REPAIR TABLE clientes_part;

SELECT *
FROM clientes_part
WHERE sexo = 'F';

-- Query 6
SELECT id,
	idade,
	limite_credito
FROM clientes_part
WHERE sexo = 'M'
ORDER BY limite_credito DESC;

-- Query 7
ALTER TABLE clientes
ADD COLUMNS (estado string);

SELECT *
FROM clientes;

-- Query 8 (Deleção da tabela)
DROP TABLE clientes;
