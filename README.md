# SQL Essencial - Projetos

Este repositório contém três projetos de SQL desenvolvidos durante o curso **SQL Essencial**, usando MySQL. Cada projeto aborda diferentes contextos de análise de dados e gestão de informações.

---

## Projeto I - Relatório DataLearn

### Contexto
Você faz parte da equipe de Ciência de Dados da **DataLearn**, uma plataforma de ensino online voltada para tecnologia e análise de dados. Com o crescimento do número de alunos e cursos, surgiu a necessidade de monitorar o desempenho dos estudantes, avaliar a eficácia dos cursos e entender padrões de engajamento.

### Motivação
Essas informações serão usadas por:
- **Instrutores**, que desejam melhorar o conteúdo de seus cursos.
- **Gestores de produto**, que precisam saber quais cursos atraem mais alunos.
- **Time de dados**, responsável por gerar métricas e relatórios que orientam decisões estratégicas.

### Objetivos
Transformar dados brutos das tabelas `estudantes`, `cursos` e `acessos` em informações organizadas e úteis para análise. Reforçar a prática de comandos SQL fundamentais como seleção, filtragem, ordenação, atualização e junção de tabelas.

### Roteiro do Projeto
**Parte I – Criar e Estruturar o Banco de Dados**
- Criar base de dados MySQL.
- Criar tabelas `estudantes`, `cursos` e `acessos`.
- Carregar os dados dos arquivos CSV disponíveis na pasta `Base de Dados`.

**Parte II – Inserir e Consultar Dados**
- Inserir novo curso:
  - `Introdução Ao Python`, Categoria: `Programação`, Carga Horária: 40
- Inserir novos estudantes:
  - João Mendes, 29 anos, São Paulo, Cadastro: 2024-01-15
  - Ana Barboza, 35 anos, Santos, Cadastro: 2024-03-12
  - Júlio Gonçalves, 20 anos, Santos, Cadastro: 2024-03-16

**Parte III – Consultar e Manipular Dados**
- Listar os 10 primeiros alunos cadastrados.
- Filtrar nome e carga horária dos cursos da categoria "Ciência de Dados".
- Atualizar nome do aluno `id_estudante = 45` para `'Lucas Ferreira'`.
- Listar alunos e cursos em que estão matriculados.
- Mostrar alunos sem nenhum acesso registrado.

---

## Projeto II - Gestão de Funcionários e Projetos (DataSync)

### Contexto
Você é Júnior Analyst na **DataSync**, consultoria de TI que aloca funcionários em diversos projetos. A gerência precisa monitorar alocações, status de projetos e salários.

### Objetivos
Estruturar e analisar dados de funcionários, projetos e alocações para fornecer insights gerenciais.

### Roteiro do Projeto
**Parte I – Criar e Estruturar o Banco de Dados**
- Criar base de dados MySQL.
- Criar tabelas `funcionarios`, `projetos` e `alocacao`.
- Carregar dados a partir dos CSVs na pasta `Base de Dados`.

**Parte II – Inserir Dados**
- Inserir nova funcionária: Carla Pires, Analista de Dados, Departamento: Dados, Contratação: 27/10/2025, Salário: R$ 6.500,00
- Remover alocações do projeto cancelado `id_projeto = 1005`.
- Criar nova alocação para Carla Pires no projeto `id_projeto = 1010`, com 160 horas estimadas e início em 30/10/2025.

**Parte III – Consultar e Manipular Dados**
- Listar nome, cargo e salário dos 10 funcionários mais recentes.
- Consultar projetos com status `'Suspenso'`.
- Mostrar funcionários do departamento `'Administrativo'`.
- Listar clientes distintos.
- Calcular salário médio por departamento.
- Contar total de projetos por cliente (com HAVING para clientes com mais de 5 projetos).
- Somar orçamento total de projetos `'Ativo'`.
- Encontrar salários mais alto e mais baixo.
- Listar funcionários e projetos, inclusive funcionários sem alocação (LEFT JOIN).

---

## Projeto III - Análise de Produção e Inventário de Gases Industriais (Aether Química)

### Contexto
Você é Analista de Dados da **Aether Química**, líder em produção e distribuição de gases industriais. É necessário monitorar o inventário, a capacidade das fábricas e os volumes de vendas.

### Objetivos
Fornecer relatórios precisos sobre estoques, produção e logística usando SQL.

### Roteiro do Projeto
**Parte I – Criar e Estruturar o Banco de Dados**
- Criar base de dados MySQL.
- Criar tabelas `fabricas`, `produtos_gas` e `inventario`.
- Carregar dados dos CSVs da pasta `Base de Dados`.

**Parte II – Inserir e Consultar Dados**
- Inserir novo produto: `Gás Especial - Laser`, Tipo Cilindro: P10, Preço: R$ 12,60.
- Inserir registro de inventário:
  - `id_fabrica = 1`, `id_gas = 1`, `quantidade_cilindros = 500`, `volume_m3_por_cilindro = 5.0`, `data = 25/10/2025`
- Atualizar capacidade da fábrica `id_fabrica = 5` adicionando 10.000 unidades.

**Parte III – Consultar e Manipular Dados**
- Listar fábricas da região `'Nordeste'`.
- Consultar gases com preço por m³ superior a R$ 3,00.
- Listar registros do inventário atualizados nos últimos 7 dias.
- Calcular total de cilindros e volume por tipo de gás.
- Calcular capacidade média mensal das fábricas por região.
- Contar produtos disponíveis por tipo de cilindro.
- Encontrar a fábrica com menor capacidade na região `'Sul'`.
- Listar estoque de todos os produtos e fábricas.
- Identificar fábricas sem estoque de `'Nitrogênio - Industrial'`.

---

## Como usar
1. Abra o MySQL Workbench ou outro cliente MySQL.
2. Importe os arquivos `.sql` correspondentes a cada projeto.
3. Faça upload dos arquivos `.csv` para popular as tabelas.
4. Execute as queries de exemplo para gerar relatórios e análises.

---

## Autor
**Ângelo Medeiros**  
GitHub: [https://github.com/medeirosangelo](https://github.com/medeirosangelo)
