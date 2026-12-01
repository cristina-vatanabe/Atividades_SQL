# 🗄️ Laboratórios Práticos de SQL (MySQL)

Repositório dedicado à resolução de laboratórios práticos de banco de dados relacional desenvolvidos no **MySQL**. Os exercícios abordam desde consultas fundamentais de filtragem e agregação até relacionamentos entre múltiplas tabelas com `JOIN`.

## 🛠️ Tecnologias Utilizadas
* **SGBD:** MySQL (Command Line Client)
* **Linguagem:** SQL (DDL, DML e DQL)

## 🗂️ Estrutura do Repositório
```text
├── SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql   # Lab 1: Criação, carga e consultas (GenSocial)
├── SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql   # Lab 2: Criação, carga e consultas com JOIN (Vendas)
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

## 🚀 Como Executar

1. Clone este repositório ou baixe os arquivos `.sql`:
   ```bash
   git clone https://github.com/seu-usuario/seu-repositorio.git
   ```
2. Abra o **MySQL Command Line Client** (ou outra interface como MySQL Workbench / DBeaver).
3. Execute o script desejado usando o comando `source` com o caminho do arquivo no seu computador:
   * **Para o Lab 1:**
     ```sql
     source C:\caminho\para\o\arquivo\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
     ```
   * **Para o Lab 2:**
     ```sql
     source C:\caminho\para\o\arquivo\SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql
     ```
   *(Cada script cria automaticamente seu respectivo banco de dados, tabelas, insere os registros iniciais e executa todas as consultas).*

---
*Atividades práticas desenvolvidas para estudos de Banco de Dados e SQL.*
