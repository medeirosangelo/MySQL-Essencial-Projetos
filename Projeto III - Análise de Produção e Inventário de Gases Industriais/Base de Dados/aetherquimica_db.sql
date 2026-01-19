-- ==========================================================
-- PROJETO: Projeto III - Análise de Produção e Inventário de Gases Industriais
-- Autor: Ângelo Gabriel Medeiros
-- https://www.linkedin.com/in/medeirosangelo/
-- Data: 2026-01-15
-- DESCRIÇÃO: Controle de fábricas, produtos de gás e inventário.
-- ==========================================================

-- ----------------------------------------------------------
-- 1. Criação do banco de dados
-- ----------------------------------------------------------
CREATE DATABASE IF NOT EXISTS aetherquimica_db;
USE aetherquimica_db;

-- ==========================================================
-- 2. Criação das tabelas
-- ==========================================================

-- ----------------------------------------------------------
-- Tabela: fabricas
-- Armazena informações sobre cada fábrica, sua região e capacidade mensal.
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS fabricas (
    id_fabrica INT AUTO_INCREMENT PRIMARY KEY,
    nome_fabrica VARCHAR(100) NOT NULL,
    regiao VARCHAR(50),
    capacidade_mensal_m3 INT
);

-- ----------------------------------------------------------
-- Tabela: produtos_gas
-- Armazena os produtos de gás disponíveis, tipo de cilindro e preço por m3.
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS produtos_gas (
    id_gas INT AUTO_INCREMENT PRIMARY KEY,
    nome_gas VARCHAR(150),
    tipo_cilindro VARCHAR(50),
    preco_m3 DECIMAL(8,2)
);

-- ----------------------------------------------------------
-- Tabela: inventario
-- Armazena o estoque de cada gás por fábrica, com quantidade, volume por cilindro e última atualização.
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS inventario (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_fabrica INT,
    id_gas INT,
    quantidade_cilindro INT,
    ultima_atualizacao DATE,
    volume_m3_por_cilindro DECIMAL(5,2),
    
    FOREIGN KEY (id_fabrica) REFERENCES fabricas(id_fabrica),
    FOREIGN KEY (id_gas) REFERENCES produtos_gas(id_gas)
);

-- ==========================================================
-- 3. Carregamento de dados a partir de arquivos CSV
-- OBS: Ajuste os caminhos conforme seu sistema
-- ==========================================================

-- Fabricas
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/fabricas.csv'
INTO TABLE fabricas
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Produtos de gás
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/produtos_gas.csv'
INTO TABLE produtos_gas
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Inventário
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/inventario.csv'
INTO TABLE inventario
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- ==========================================================
-- 4. Consultas básicas para validação
-- ==========================================================
-- Visualizar todas as fábricas
SELECT * FROM fabricas;

-- Visualizar todos os produtos de gás
SELECT * FROM produtos_gas;

-- Visualizar inventário completo
SELECT * FROM inventario;

-- ==========================================================
-- 5. Inserções manuais de dados adicionais
-- ==========================================================
-- Inserir novo produto de gás
INSERT INTO produtos_gas (nome_gas, tipo_cilindro, preco_m3)
VALUES ('Gás Especial - Laser', 'P10', 12.50);

-- Inserir estoque no inventário
INSERT INTO inventario (id_fabrica, id_gas, quantidade_cilindro, ultima_atualizacao, volume_m3_por_cilindro)
VALUES (1, 1, 500, '2026-01-19', 5.0);

-- ==========================================================
-- 6. Consultas de filtro e atualização
-- ==========================================================
-- Consulta fábrica específica
SELECT * FROM fabricas
WHERE id_fabrica = 5;

-- Atualizar capacidade mensal de fábricas
UPDATE fabricas
SET capacidade_mensal_m3 = capacidade_mensal_m3 + 1000
WHERE id_fabrica = 5;

-- Consultar fábricas por região
SELECT nome_fabrica, regiao, capacidade_mensal_m3
FROM fabricas
WHERE regiao = 'Nordeste';

-- Consultar produtos de gás acima de um preço
SELECT nome_gas, tipo_cilindro
FROM produtos_gas
WHERE preco_m3 > 3.00;

-- Consultar inventário atualizado na última semana
SELECT *
FROM inventario
WHERE ultima_atualizacao >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- ==========================================================
-- 7. Consultas de relatórios e agregações
-- ==========================================================
-- Total de cilindros e volume total por gás
SELECT  
    pg.nome_gas,  
    SUM(i.quantidade_cilindro) AS total_cilindros, 
    SUM(i.quantidade_cilindro * i.volume_m3_por_cilindro) AS volume_total_m3
FROM inventario i
INNER JOIN produtos_gas pg ON i.id_gas = pg.id_gas
GROUP BY pg.nome_gas
ORDER BY volume_total_m3 DESC;

-- Média de capacidade das fábricas por região
SELECT
    regiao,
    AVG(capacidade_mensal_m3) AS capacidade_media_m3
FROM fabricas
GROUP BY regiao
ORDER BY capacidade_media_m3 DESC;

-- Contagem de produtos por tipo de cilindro
SELECT
    tipo_cilindro,
    COUNT(id_gas) AS total_produtos
FROM produtos_gas
GROUP BY tipo_cilindro
ORDER BY total_produtos DESC;

-- Fábrica com menor capacidade na região Sul
SELECT
    id_fabrica
FROM fabricas
WHERE regiao = 'Sul'
ORDER BY capacidade_mensal_m3 ASC
LIMIT 1;

-- Relação de fábricas e gases em estoque
SELECT
    f.nome_fabrica,
    pg.nome_gas
FROM inventario i
INNER JOIN fabricas f ON i.id_fabrica = f.id_fabrica
INNER JOIN produtos_gas pg ON i.id_gas = pg.id_gas
ORDER BY f.nome_fabrica, pg.nome_gas;

-- Estoque por região e gás
SELECT
    f.regiao,
    pg.nome_gas,
    i.quantidade_cilindro
FROM inventario i
INNER JOIN fabricas f ON i.id_fabrica = f.id_fabrica
INNER JOIN produtos_gas pg ON i.id_gas = pg.id_gas
ORDER BY f.regiao, pg.nome_gas;

-- Total de cilindros por gás (incluindo gases sem estoque)
SELECT
    pg.nome_gas,
    COALESCE(SUM(i.quantidade_cilindro), 0) AS total_cilindros_em_estoque
FROM produtos_gas pg
LEFT JOIN inventario i ON pg.id_gas = i.id_gas
GROUP BY pg.id_gas, pg.nome_gas
ORDER BY total_cilindros_em_estoque DESC;

-- Fábricas que não possuem Nitrogênio - Industrial em estoque
SELECT
    f.nome_fabrica,
    f.regiao
FROM fabricas f
LEFT JOIN (
    SELECT i.id_fabrica
    FROM inventario i
    INNER JOIN produtos_gas pg ON i.id_gas = pg.id_gas
    WHERE pg.nome_gas = 'Nitrogênio - Industrial'
) AS estoque_nitrogenio ON f.id_fabrica = estoque_nitrogenio.id_fabrica
WHERE estoque_nitrogenio.id_fabrica IS NULL
ORDER BY f.nome_fabrica;


