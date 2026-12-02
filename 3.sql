-- Tarefa 3. Exiba o nome de cada produto, seu total de vendas e classifique-o como “Receita Alta” se o total de vendas exceder R$ 300, caso contrário, “Receita Baixa”.
USE vendas_lab2_db;

SELECT pr.nome_produto, 
       SUM(pe.total) AS total_vendas, 
       CASE
			WHEN SUM(pe.total) > 300 THEN 'Receita alta'
            ELSE 'Receita baixa'
            END AS categoria_receita
FROM pedidos AS pe
INNER JOIN produtos AS pr 
ON pe.id_produto = pr.id_produto
GROUP BY pr.nome_produto;