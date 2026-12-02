# 🗄️ Laboratórios Práticos de SQL (MySQL)

Repositório dedicado à resolução de laboratórios práticos de banco de dados relacional desenvolvidos no **MySQL**. Os exercícios abordam desde consultas fundamentais de filtragem e agregação até relacionamentos entre múltiplas tabelas com `JOIN`, estruturas condicionais (`CASE`), filtros de grupos (`HAVING`) e manipulação de texto.

## 🛠️ Tecnologias Utilizadas
* **SGBD:** MySQL (Command Line Client)
* **Linguagem:** SQL (DDL, DML e DQL)

## 🗂️ Estrutura do Repositório
```text
├── SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql   # Lab 1: Criação, carga e consultas (GenSocial)
├── SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql   # Lab 2: Criação, carga e consultas com JOIN (Vendas)
├── lab_final/                              # Lab Final: Consultas avançadas em vendas_lab2_db
│   ├── 1.sql
│   ├── 2.sql
│   ├── 3.sql
│   ├── 4.sql
│   ├── 5.sql
│   └── 6.sql
└── README.md                               # Documentação consolidada dos laboratórios
```

---

## 📱 Lab SQL 1: Análise de Dados da GenSocial

Laboratório prático com o objetivo de simular o trabalho de análise de dados na rede social fictícia **GenSocial**, escrevendo consultas SQL para filtrar, classificar, agrupar e resumir métricas de engajamento dos usuários.

### 🧩 Estrutura do Banco de Dados (`midia_social_db`)

O banco contém a tabela principal **`dados_usuarios`**, que armazena o perfil e as métricas de interação de cada conta:

| Coluna | Tipo | Descrição |
| :--- | :--- | :--- |
| `id_usuario` | `INT` (PK, Auto Increment) | Identificador único do usuário. |
| `nome_conta` | `VARCHAR(100)` | Nome da conta (`@`) na rede social. |
| `nome_usuario` | `VARCHAR(100)` | Nome completo do usuário. |
| `idade` | `INT` | Idade do usuário em anos. |
| `genero` | `VARCHAR(10)` | Gênero (`Feminino`, `Masculino` ou `Outro`). |
| `data_ingresso` | `DATE` | Data de cadastro na plataforma (`AAAA-MM-DD`). |
| `publicacoes` | `INT` | Total de postagens feitas. |
| `curtidas` | `INT` | Total de curtidas recebidas. |
| `seguidores` | `INT` | Quantidade de seguidores da conta. |
| `seguindo` | `INT` | Quantidade de contas seguidas pelo usuário. |

### 📝 Consultas Resolvidas (Lab 1)

#### Tarefa 1: Ranking de seguidores
**Objetivo:** Obter todos os nomes de contas e seu número de seguidores em ordem decrescente.  
**Conceitos:** `SELECT`, `ORDER BY ... DESC`.

```sql
SELECT nome_conta, seguidores
FROM dados_usuarios
ORDER BY seguidores DESC;
```

#### Tarefa 2: Usuárias antigas da plataforma
**Objetivo:** Recuperar os nomes de contas das usuárias do gênero feminino que ingressaram antes de 2020.  
**Conceitos:** `WHERE`, operador lógico `AND`, comparação de datas.

```sql
SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino' AND data_ingresso < '2020-01-01';
```

#### Tarefa 3: Filtro combinado de engajamento
**Objetivo:** Encontrar usuários com mais de 100 publicações e menos de 500 curtidas.  
**Conceitos:** Filtros numéricos combinados com `WHERE` e `AND`.

```sql
SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE publicacoes > 100 AND curtidas < 500;
```

#### Tarefa 4: Novos usuários a partir de 2020
**Objetivo:** Contar quantos usuários ingressaram após 1º de janeiro de 2020.  
**Conceitos:** Função de agregação `COUNT()`, alias (`AS`).

```sql
SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';
```

#### Tarefa 5: Total de curtidas por gênero
**Objetivo:** Agrupar usuários por gênero e exibir o total de curtidas de cada grupo.  
**Conceitos:** `SUM()`, `GROUP BY`.

```sql
SELECT genero, SUM(curtidas) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;
```

#### Tarefa 6: Volume total de publicações
**Objetivo:** Calcular o número total de postagens feitas por todos os usuários combinados.  
**Conceitos:** Função de agregação `SUM()`.

```sql
SELECT SUM(publicacoes) AS total_publicacoes
FROM dados_usuarios;
```

#### Tarefa 7: Média de curtidas para contas maiores
**Objetivo:** Calcular a média de curtidas para usuários com mais de 200 seguidores (agrupados por quantidade de seguidores).  
**Conceitos:** `AVG()`, `WHERE`, `GROUP BY`.

```sql
SELECT AVG(curtidas) AS media_curtidas
FROM dados_usuarios
WHERE seguidores > 200
GROUP BY seguidores;
```

#### Tarefa 8: Top 3 contas mais curtidas
**Objetivo:** Listar o nome da conta e as curtidas dos três usuários com maior número de curtidas.  
**Conceitos:** `ORDER BY ... DESC`, `LIMIT`.

```sql
SELECT nome_conta, curtidas
FROM dados_usuarios
ORDER BY curtidas DESC
LIMIT 3;
```

---

## 🛒 Lab SQL 2: Análise de Vendas com JOIN

Laboratório prático focado na análise de transações comerciais utilizando junções entre tabelas (`INNER JOIN`) combinadas com funções de agregação e ordenação para extrair indicadores de desempenho de vendas.

### 🧩 Estrutura do Banco de Dados (`vendas_lab2_db`)

O banco relacional é composto por três tabelas interligadas por chaves estrangeiras:

#### 1. Tabela `produtos`
| Coluna | Tipo | Descrição |
| :--- | :--- | :--- |
| `id_produto` | `INT` (PK) | Identificador único do produto. |
| `nome_produto` | `VARCHAR(100)` | Nome comercial do produto. |
| `preco` | `DECIMAL(10, 2)` | Preço unitário do produto. |

#### 2. Tabela `clientes`
| Coluna | Tipo | Descrição |
| :--- | :--- | :--- |
| `id_cliente` | `INT` (PK) | Identificador único do cliente. |
| `nome_cliente` | `VARCHAR(100)` | Nome completo do cliente. |

#### 3. Tabela `pedidos`
| Coluna | Tipo | Descrição |
| :--- | :--- | :--- |
| `id_pedido` | `INT` (PK) | Identificador único do pedido. |
| `data_pedido` | `DATE` | Data em que o pedido foi realizado (`AAAA-MM-DD`). |
| `id_cliente` | `INT` (FK) | Referência ao cliente (`clientes.id_cliente`). |
| `id_produto` | `INT` (FK) | Referência ao produto comprado (`produtos.id_produto`). |
| `quantidade` | `INT` | Quantidade de unidades adquiridas no pedido. |
| `total` | `DECIMAL(10, 2)` | Valor total da transação. |

### 📝 Consultas Resolvidas (Lab 2)

#### Tarefa 1: Valor total de vendas por cliente
**Objetivo:** Calcular o valor total comprado por cada cliente.  
**Conceitos:** `INNER JOIN`, `SUM()`, `GROUP BY`.

```sql
SELECT clientes.nome_cliente, SUM(pedidos.total) AS total_vendas
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.nome_cliente;
```

#### Tarefa 2: Produto com maior volume de vendas
**Objetivo:** Identificar o produto com a maior quantidade total de unidades vendidas.  
**Conceitos:** `INNER JOIN`, `SUM()`, `GROUP BY`, `ORDER BY ... DESC`, `LIMIT`.

```sql
SELECT produtos.nome_produto, SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto
ORDER BY quantidade_total DESC
LIMIT 1;
```

#### Tarefa 3: Receita total por produto
**Objetivo:** Calcular o faturamento total gerado por cada produto.  
**Conceitos:** `INNER JOIN`, `SUM()`, `GROUP BY`.

```sql
SELECT produtos.nome_produto, SUM(pedidos.total) AS receita_total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto;
```

#### Tarefa 4: Volume de pedidos por data
**Objetivo:** Contar quantos pedidos foram realizados em cada dia.  
**Conceitos:** `COUNT()`, `GROUP BY`.

```sql
SELECT data_pedido, COUNT(id_pedido) AS total_pedidos
FROM pedidos
GROUP BY data_pedido;
```

#### Tarefa 5: Top 3 clientes por faturamento
**Objetivo:** Listar os três principais clientes em termos de valor total de vendas.  
**Conceitos:** `INNER JOIN`, `SUM()`, `GROUP BY`, `ORDER BY ... DESC`, `LIMIT`.

```sql
SELECT clientes.nome_cliente, SUM(pedidos.total) AS total_vendas
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.nome_cliente
ORDER BY total_vendas DESC
LIMIT 3;
```

---

## 🏆 Lab Final SQL: Consultas Avançadas de Vendas

Desafio final desenvolvido sobre o banco **`vendas_lab2_db`**, consolidando todos os conceitos aprendidos: múltiplos tipos de `JOIN`, classificação condicional com `CASE`, filtragem de grupos com `HAVING`, manipulação de strings (`SUBSTRING`, `LOWER`) e agregações. Cada consulta foi escrita do zero em seu respectivo arquivo (`1.sql` a `6.sql`).

### 📝 Consultas Resolvidas (Lab Final)

#### Tarefa 1 (`1.sql`): Pedidos de produtos acima de R$ 25,00
**Objetivo:** Obter todos os pedidos de produtos cujo preço unitário custa mais de R$ 25, exibindo `id_pedido`, `id_produto`, `quantidade` e `total`.  
**Conceitos:** `LEFT JOIN`, filtro relacional com `WHERE`.

```sql
USE vendas_lab2_db;

SELECT pe.id_pedido, 
       pe.id_produto, 
       pe.quantidade,
       pe.total AS total
FROM pedidos AS pe
LEFT JOIN produtos AS pr
ON pe.id_produto = pr.id_produto
WHERE pr.preco > 25;
```

#### Tarefa 2 (`2.sql`): Ranking de clientes por quantidade de itens
**Objetivo:** Listar cada cliente e a quantidade total de produtos solicitados, ordenados da maior para a menor quantidade.  
**Conceitos:** `INNER JOIN`, `SUM()`, `GROUP BY`, `ORDER BY ... DESC`.

```sql
USE vendas_lab2_db;

SELECT c.nome_cliente, SUM(pe.quantidade) AS quantidade_total
FROM pedidos AS pe
INNER JOIN clientes AS c
ON pe.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY quantidade_total DESC;
```

#### Tarefa 3 (`3.sql`): Classificação de produtos por faixa de receita
**Objetivo:** Exibir o nome de cada produto, seu total de vendas e classificá-lo como `"Receita Alta"` se exceder R$ 300, ou `"Receita Baixa"` caso contrário.  
**Conceitos:** `INNER JOIN`, `SUM()`, estrutura condicional `CASE WHEN ... THEN ... ELSE ... END`, `GROUP BY`.

```sql
USE vendas_lab2_db;

SELECT pr.nome_produto, 
       SUM(pe.total) AS total_vendas, 
       CASE
           WHEN SUM(pe.total) > 300 THEN 'Receita Alta'
           ELSE 'Receita Baixa'
       END AS categoria_receita
FROM pedidos AS pe
INNER JOIN produtos AS pr 
ON pe.id_produto = pr.id_produto
GROUP BY pr.nome_produto;
```

#### Tarefa 4 (`4.sql`): Clientes recorrentes em dezembro de 2023
**Objetivo:** Encontrar clientes que fizeram pelo menos dois pedidos em dezembro de 2023, com cada pedido totalizando mais de R$ 100, exibindo nome e contagem de pedidos qualificados.  
**Conceitos:** `INNER JOIN`, filtro de intervalo de datas com `WHERE`, `COUNT()`, `GROUP BY`, filtro de agregação com `HAVING`.

```sql
USE vendas_lab2_db;

SELECT c.nome_cliente, 
       COUNT(pe.id_pedido) AS total_pedidos
FROM pedidos AS pe
INNER JOIN clientes AS c
ON pe.id_cliente = c.id_cliente
WHERE pe.data_pedido >= '2023-12-01'
  AND pe.data_pedido < '2024-01-01'
  AND pe.total > 100
GROUP BY c.nome_cliente
HAVING COUNT(pe.id_pedido) >= 2;
```

#### Tarefa 5 (`5.sql`): Relatório resumido de pedidos com nome abreviado
**Objetivo:** Listar cada pedido exibindo os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido.  
**Conceitos:** Múltiplos `LEFT JOIN`, função de texto `SUBSTRING()`, `ORDER BY`.

```sql
USE vendas_lab2_db;

SELECT pe.id_pedido, 
       SUBSTRING(c.nome_cliente, 1, 3) AS nome_cliente_abreviado, 
       pr.nome_produto, 
       pe.total 
FROM pedidos AS pe
LEFT JOIN clientes AS c
ON pe.id_cliente = c.id_cliente
LEFT JOIN produtos AS pr
ON pe.id_produto = pr.id_produto
ORDER BY pr.nome_produto;
```

#### Tarefa 6 (`6.sql`): Volume total por produto padronizado em minúsculas
**Objetivo:** Agrupar os pedidos pelo nome do produto convertido para letras minúsculas, exibindo a quantidade total pedida ordenada alfabeticamente.  
**Conceitos:** `INNER JOIN`, função de texto `LOWER()`, `SUM()`, `GROUP BY`, `ORDER BY`.

```sql
USE vendas_lab2_db;

SELECT LOWER(pr.nome_produto) AS nome_produto_minusculo,
       SUM(pe.quantidade) AS quantidade_total_pedida
FROM pedidos AS pe
INNER JOIN produtos AS pr
ON pe.id_produto = pr.id_produto
GROUP BY nome_produto_minusculo
ORDER BY nome_produto_minusculo;
```

---

## 🚀 Como Executar

1. Clone este repositório ou baixe os arquivos `.sql`:
   ```bash
   git clone https://github.com/seu-usuario/seu-repositorio.git
   ```
2. Abra o **MySQL Command Line Client** (ou outra interface como MySQL Workbench / DBeaver).
3. Execute os scripts utilizando o comando `source` com o caminho completo dos arquivos no seu computador:
   * **Para o Lab 1:**
     ```sql
     source C:\caminho\para\o\arquivo\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
     ```
   * **Para o Lab 2 (cria o banco `vendas_lab2_db` necessário para o Lab Final):**
     ```sql
     source C:\caminho\para\o\arquivo\SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql
     ```
   * **Para o Lab Final (execute individualmente após rodar o Lab 2):**
     ```sql
     source C:\caminho\para\o\arquivo\1.sql
     ```

---
*Atividades práticas desenvolvidas para estudos de Banco de Dados e SQL.*
