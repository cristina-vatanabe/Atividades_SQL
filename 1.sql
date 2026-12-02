-- Tarefa 1. Obtenha todos os pedidos de produtos que custam mais de R$ 25, exibindo id_pedido, id_produto, quantidade e total.
USE vendas_lab2_db;

SELECT pe.id_pedido, 
	   pe.id_produto, 
       pe.quantidade,
       pe.total AS total

FROM pedidos AS pe
LEFT JOIN produtos AS pr
ON pe.id_produto = pr.id_produto

WHERE pr.preco > 25;


