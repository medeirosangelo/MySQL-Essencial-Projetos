-- =========================================
-- PROJETO I – Banco de Dados DataLearn
-- Autor: Ângelo Gabriel Medeiros
-- https://www.linkedin.com/in/medeirosangelo/
-- Data: 2026-01-15
-- Descrição: Criação do banco de dados e tabelas para gerenciamento
--             de estudantes, cursos e acessos, com carga de dados CSV.
-- =========================================

-- ---------------------------------------------------
-- PASSO 0: REMOVER BANCO EXISTENTE (SE HOUVER)
-- ---------------------------------------------------
DROP DATABASE IF EXISTS datalearn;

-- ---------------------------------------------------
-- PASSO 1: CRIAR E USAR O BANCO DE DADOS
-- ---------------------------------------------------
CREATE DATABASE datalearn;
USE datalearn;

-- ---------------------------------------------------
-- PASSO 2: CRIAR TABELA DE ESTUDANTES
-- ---------------------------------------------------
CREATE TABLE estudantes (
    id_estudante INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único do estudante
    nome VARCHAR(100) NOT NULL,                  -- Nome completo do estudante
    idade INT,                                   -- Idade do estudante
    cidade VARCHAR(100),                         -- Cidade de residência
    data_cadastro DATE                           -- Data de cadastro no sistema
);

-- ---------------------------------------------------
-- PASSO 3: CRIAR TABELA DE CURSOS
-- ---------------------------------------------------
CREATE TABLE cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,  -- Identificador único do curso
    nome_curso VARCHAR(100) NOT NULL,         -- Nome do curso
    categoria VARCHAR(50),                     -- Categoria do curso (ex.: Programação, Dados)
    carga_horaria INT                          -- Carga horária em horas
);

-- ---------------------------------------------------
-- PASSO 4: CRIAR TABELA DE ACESSOS
-- ---------------------------------------------------
CREATE TABLE acessos (
    id_acesso INT AUTO_INCREMENT PRIMARY KEY,   -- Identificador do acesso
    id_estudante INT NOT NULL,                  -- Referência ao estudante
    id_curso INT NOT NULL,                      -- Referência ao curso
    data_acesso DATE,                           -- Data em que o estudante acessou o curso
    nota_final DECIMAL(5,2),                    -- Nota final obtida no curso
    FOREIGN KEY (id_estudante) REFERENCES estudantes(id_estudante),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

-- ---------------------------------------------------
-- PASSO 5: VERIFICAR SE O SERVIDOR PERMITE LOAD DATA INFILE
-- ---------------------------------------------------
SHOW VARIABLES LIKE 'local_infile';

-- ---------------------------------------------------
-- PASSO 6: IMPORTAR DADOS DOS ARQUIVOS CSV
-- Observação: arquivos devem estar na pasta permitida pelo MySQL (secure_file_priv)
-- ---------------------------------------------------

-- Importar estudantes
LOAD DATA INFILE 
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/estudantes.csv'
INTO TABLE estudantes
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n' 
IGNORE 1 ROWS
(nome, idade, cidade, data_cadastro);

-- Importar cursos
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cursos.csv'
INTO TABLE cursos
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n' 
IGNORE 1 ROWS
(nome_curso, categoria, carga_horaria);

-- Importar acessos
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/acessos.csv'
INTO TABLE acessos
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n' 
IGNORE 1 ROWS
(id_estudante, id_curso, data_acesso, nota_final);

-- ---------------------------------------------------
-- PASSO 7: VERIFICAR ESTRUTURA DAS TABELAS
-- ---------------------------------------------------
DESCRIBE cursos;
DESCRIBE estudantes;
DESCRIBE acessos;

-- ---------------------------------------------------
-- PASSO 8: CONSULTAS DE TESTE E EXEMPLOS
-- ---------------------------------------------------

-- Exibir todos os estudantes
SELECT * FROM estudantes;

-- Inserir novo estudante manualmente
INSERT INTO estudantes (nome, idade, cidade, data_cadastro) 
VALUES ('João Mendes', 29, 'São Paulo', '2024-01-15');

-- Inserir novo curso manualmente
INSERT INTO cursos (nome_curso, categoria, carga_horaria)
VALUES ('Introdução ao Python', 'Programação', 40);

-- Consultar estudantes ordenados por data de cadastro
SELECT
    cidade,
    nome,
    data_cadastro
FROM estudantes
ORDER BY data_cadastro ASC
LIMIT 10;

-- Consultar cursos filtrando por categoria que contenha "dados"
SELECT  
    nome_curso,  
    categoria,  
    carga_horaria 
FROM cursos 
WHERE categoria LIKE '%dados%';

-- Atualizar nome de um estudante específico
UPDATE estudantes
SET nome = 'Lucas Ferreira'
WHERE id_estudante = 45;

-- Consultar estudantes e cursos que eles acessaram (JOIN interno)
SELECT
    e.nome AS nome_estudante,
    c.nome_curso AS nome_curso
FROM estudantes AS e
JOIN acessos AS a ON e.id_estudante = a.id_estudante
JOIN cursos AS c ON a.id_curso = c.id_curso
ORDER BY e.nome;

-- Consultar estudantes que NÃO possuem acessos registrados (LEFT JOIN + NULL)
SELECT
    e.id_estudante,
    e.nome,
    e.cidade
FROM estudantes AS e
LEFT JOIN acessos AS a ON e.id_estudante = a.id_estudante
WHERE a.id_estudante IS NULL;
