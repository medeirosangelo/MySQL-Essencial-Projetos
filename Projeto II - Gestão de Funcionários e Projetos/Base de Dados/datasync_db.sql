-- ========================================================
--  Projeto: Gestão de Funcionários e Projetos
--  Banco de Dados: datasync_db
--  Autor: Ângelo Gabriel Medeiros
--  https://www.linkedin.com/in/medeirosangelo/
--  Descrição: Estrutura para gerenciar funcionários, projetos
--             e suas alocações, com consultas de análise.
-- ========================================================

-- ==============================================
-- 1. Criação do schema
-- ==============================================
CREATE SCHEMA IF NOT EXISTS datasync_db;
USE datasync_db;

-- ==============================================
-- 2. Criação das tabelas
-- ==============================================

-- Tabela: Funcionários
CREATE TABLE IF NOT EXISTS funcionarios (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,   -- ID único do funcionário
    nome VARCHAR(100) NOT NULL,                       -- Nome completo
    cargo VARCHAR(100),                               -- Cargo na empresa
    departamento VARCHAR(50),                         -- Departamento
    data_contratacao DATE,                            -- Data de contratação
    salario DECIMAL(10,2)                             -- Salário
);

-- Tabela: Projetos
CREATE TABLE IF NOT EXISTS projetos (
    id_projeto INT AUTO_INCREMENT PRIMARY KEY,        -- ID único do projeto
    nome_projeto VARCHAR(100) NOT NULL,               -- Nome do projeto
    cliente VARCHAR(100),                              -- Cliente do projeto
    status_projeto VARCHAR(50),                        -- Status (Ativo, Suspenso, Concluído)
    orcamento DECIMAL(12,2)                            -- Orçamento do projeto
);

-- Tabela: Alocação de funcionários em projetos
CREATE TABLE IF NOT EXISTS alocacao(
    id_alocacao INT AUTO_INCREMENT PRIMARY KEY,       -- ID da alocação
    id_funcionario INT NOT NULL,                       -- FK para funcionarios
    id_projeto INT NOT NULL,                           -- FK para projetos
    data_inicio DATE,                                  -- Data de início da alocação
    horas_estimadas INT,                               -- Total de horas previstas
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario),
    FOREIGN KEY (id_projeto) REFERENCES projetos(id_projeto)
);

-- ==============================================
-- 3. Importação de dados via CSV
-- Observação: Arquivos devem estar no diretório 
-- 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/'
-- ==============================================
-- Importa funcionários
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/funcionarios.csv'
INTO TABLE funcionarios
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Importa projetos
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/projetos.csv'
INTO TABLE projetos
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Importa alocações
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/alocacao.csv'
INTO TABLE alocacao 
FIELDS TERMINATED BY ',' ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n' 
IGNORE 1 ROWS; 

-- ==============================================
-- 4. Consultas básicas
-- ==============================================

-- Visualizar todos os funcionários
SELECT * FROM funcionarios;

-- Inserir um novo funcionário
INSERT INTO funcionarios (nome, cargo, departamento, data_contratacao, salario)
VALUES ('Ângelo Medeiros', 'Analista de Dados', 'Dados', '2025-05-05', 9000.00);

-- Selecionar um projeto específico
SELECT * FROM projetos
WHERE id_projeto = 1005;

-- Remover alocações de um projeto
DELETE FROM alocacao 
WHERE id_projeto = 1005; 

-- Buscar ID de um funcionário pelo nome
SELECT id_funcionario
FROM funcionarios
WHERE nome = 'Ângelo Medeiros';

-- Inserir uma alocação
INSERT INTO alocacao (id_funcionario, id_projeto, data_inicio, horas_estimadas)
VALUES(801, 1010, '2026-01-19', 160);

-- Conferir alocação específica
SELECT * FROM alocacao
WHERE id_alocacao = 801;

-- ==============================================
-- 5. Consultas de análise
-- ==============================================

-- Top 10 funcionários mais recentes
SELECT nome, cargo, salario
FROM funcionarios
ORDER BY data_contratacao DESC
LIMIT 10;

-- Projetos suspensos
SELECT nome_projeto, orcamento
FROM projetos
WHERE status_projeto = 'Suspenso';

-- Funcionários do departamento Administrativo
SELECT * FROM funcionarios
WHERE departamento = 'Administrativo';

-- Lista de clientes distintos
SELECT DISTINCT cliente
FROM projetos
ORDER BY cliente;

-- Salário médio por departamento
SELECT departamento, AVG(salario) AS salario_medio
FROM funcionarios
GROUP BY departamento
ORDER BY salario_medio DESC;

-- Clientes com mais de 5 projetos
SELECT cliente, COUNT(id_projeto) AS total_projetos
FROM projetos
GROUP BY cliente
HAVING total_projetos > 5
ORDER BY total_projetos DESC;

-- Orçamento total de projetos ativos
SELECT SUM(orcamento) AS orcamento_total_ativo
FROM projetos
WHERE status_projeto = 'Ativo';

-- Maior e menor salário
SELECT
    MAX(salario) AS salario_mais_alto,
    MIN(salario) AS salario_mais_baixo
FROM funcionarios;

-- Funcionários e os projetos em que estão alocados
SELECT f.nome AS nome_funcionario, p.nome_projeto
FROM funcionarios f
INNER JOIN alocacao a ON f.id_funcionario = a.id_funcionario
INNER JOIN projetos p ON a.id_projeto = p.id_projeto
ORDER BY nome_funcionario, p.nome_projeto;

-- Lista completa com funcionários mesmo sem alocação
SELECT f.nome AS nome_funcionario, p.nome_projeto 
FROM funcionarios f 
LEFT JOIN alocacao a ON f.id_funcionario = a.id_funcionario 
LEFT JOIN projetos p ON a.id_projeto = p.id_projeto 
ORDER BY f.nome; 

-- Funcionários e clientes dos projetos
SELECT f.nome AS nome_funcionario, p.nome_projeto, p.cliente AS nome_cliente 
FROM funcionarios f 
INNER JOIN alocacao a ON f.id_funcionario = a.id_funcionario 
INNER JOIN projetos p ON a.id_projeto = p.id_projeto 
ORDER BY p.cliente, p.nome_projeto, f.nome;

-- Funcionários sem alocação
SELECT f.nome AS nome_funcionario, f.cargo 
FROM funcionarios f 
LEFT JOIN alocacao a ON f.id_funcionario = a.id_funcionario 
WHERE a.id_funcionario IS NULL  
ORDER BY f.nome; 
