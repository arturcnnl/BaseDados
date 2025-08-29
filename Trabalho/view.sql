USE SecondChances;

CREATE VIEW view_vendas_cliente AS
SELECT c.id, c.nome, COUNT(v.nr_vend) AS total_vendas, SUM(v.preço_ttl) AS total_valor
FROM cliente c
LEFT JOIN venda v ON c.id = v.nr_vend
GROUP BY c.id, c.nome;
SELECT * FROM view_vendas_cliente;