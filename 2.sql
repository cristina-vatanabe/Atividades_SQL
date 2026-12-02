-- Tarefa 2. Liste cada cliente e a quantidade total de produtos solicitados, ordenados pela maior quantidade total.
USE vendas_lab2_db;

SELECT c.nome_cliente, SUM(pe.quantidade) AS quantidade_total
FROM pedidos AS pe
INNER JOIN clientes AS c
ON pe.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY quantidade_total DESC;
