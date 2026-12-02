-- Tarefa 5. Liste cada pedido com os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido.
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


