# 📱 Lab SQL 1: Análise de Dados da GenSocial

Laboratório prático de banco de dados relacional desenvolvido no **MySQL**. O objetivo da atividade é simular o trabalho de análise de dados na rede social fictícia **GenSocial**, escrevendo consultas SQL para filtrar, classificar, agrupar e resumir métricas de engajamento dos usuários.

## 🛠️ Tecnologias Utilizadas
* **SGBD:** MySQL (Command Line Client)
* **Linguagem:** SQL (DDL, DML e DQL)

## 🗂️ Estrutura do Repositório
```text
├── SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql   # Script completo (criação, carga de dados e consultas)
└── README.md                               # Documentação do laboratório
```

## 🧩 Estrutura do Banco de Dados (`midia_social_db`)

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

## 📝 Consultas Resolvidas

### Tarefa 1: Ranking de seguidores
**Objetivo:** Obter todos os nomes de contas e seu número de seguidores em ordem decrescente.  
**Conceitos:** `SELECT`, `ORDER BY ... DESC`.

```sql
SELECT nome_conta, seguidores
FROM dados_usuarios
ORDER BY seguidores DESC;
```

### Tarefa 2: Usuárias antigas da plataforma
**Objetivo:** Recuperar os nomes de contas das usuárias do gênero feminino que ingressaram antes de 2020.  
**Conceitos:** `WHERE`, operador lógico `AND`, comparação de datas.

```sql
SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino' AND data_ingresso < '2020-01-01';
```

### Tarefa 3: Filtro combinado de engajamento
**Objetivo:** Encontrar usuários com mais de 100 publicações e menos de 500 curtidas.  
**Conceitos:** Filtros numéricos combinados com `WHERE` e `AND`.

```sql
SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE publicacoes > 100 AND curtidas < 500;
```

### Tarefa 4: Novos usuários a partir de 2020
**Objetivo:** Contar quantos usuários ingressaram após 1º de janeiro de 2020.  
**Conceitos:** Função de agregação `COUNT()`, alias (`AS`).

```sql
SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';
```

### Tarefa 5: Total de curtidas por gênero
**Objetivo:** Agrupar usuários por gênero e exibir o total de curtidas de cada grupo.  
**Conceitos:** `SUM()`, `GROUP BY`.

```sql
SELECT genero, SUM(curtidas) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;
```

### Tarefa 6: Volume total de publicações
**Objetivo:** Calcular o número total de postagens feitas por todos os usuários combinados.  
**Conceitos:** Função de agregação `SUM()`.

```sql
SELECT SUM(publicacoes) AS total_publicacoes
FROM dados_usuarios;
```

### Tarefa 7: Média de curtidas para contas maiores
**Objetivo:** Calcular a média de curtidas para usuários com mais de 200 seguidores (agrupados por quantidade de seguidores).  
**Conceitos:** `AVG()`, `WHERE`, `GROUP BY`.

```sql
SELECT AVG(curtidas) AS media_curtidas
FROM dados_usuarios
WHERE seguidores > 200
GROUP BY seguidores;
```

### Tarefa 8: Top 3 contas mais curtidas
**Objetivo:** Listar o nome da conta e as curtidas dos três usuários com maior número de curtidas.  
**Conceitos:** `ORDER BY ... DESC`, `LIMIT`.

```sql
SELECT nome_conta, curtidas
FROM dados_usuarios
ORDER BY curtidas DESC
LIMIT 3;
```

## 🚀 Como Executar

1. Clone este repositório ou baixe o arquivo `.sql`:
   ```bash
   git clone https://github.com/seu-usuario/seu-repositorio.git
   ```
2. Abra o **MySQL Command Line Client** (ou outra interface como MySQL Workbench / DBeaver).
3. Execute o script completo usando o comando `source` com o caminho do arquivo no seu computador:
   ```sql
   source C:\caminho\para\o\arquivo\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
   ```
   *(O script criará automaticamente o banco `midia_social_db`, a tabela `dados_usuarios`, inserirá os registros iniciais e executará todas as consultas).*

---
*Atividade prática desenvolvida para estudos de Banco de Dados e SQL.*
