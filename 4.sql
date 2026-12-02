-- Tarefa 4. Encontre clientes que fizeram pelo menos dois pedidos em dezembro de 2023, com cada pedido totalizando mais de R$ 100. Exiba seus nomes e o número de pedidos qualificados.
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
