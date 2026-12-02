-- Tarefa 6. Agrupe os pedidos pelo nome do produto, converta os nomes dos produtos para minúsculas e mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto.

SELECT LOWER(pr.nome_produto) AS nome_produto_minusculo,
                SUM(pe.quantidade) AS quantidade_total_pedidos

FROM pedidos AS pe

INNER JOIN produtos AS pr
ON pe.id_produto = pr.id_produto

GROUP BY nome_produto_minusculo

ORDER BY nome_produto_minusculo;
