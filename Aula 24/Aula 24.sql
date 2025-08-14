-- 1)
SELECT p.nome
FROM produto p 
WHERE p.preco = (SELECT MAX(a.preco)
				 FROM (SELECT p1.preco
				 		FROM produto p1
						 	WHERE NOT EXISTS (SELECT pv.codprod
							 				  FROM produtoVendido pv
											   WHERE pv.codprod = p1.codigo))a)

-- 2)
-- Parte mais interna: retornar venda que um
-- funcionario fez a um cliente
-- Parte do meio: retornar os clientes para os quais o
-- funcionario não fez nenhuma venda
-- Parte externa: retornar funcionário para os quais 
-- não existe nenhum cliente que ele não vendeu

-- Ou seja, retornaros nomes dos funcionários que
-- fizeram pelo menos uma venda pra todos os clientes

-- 3)
SELECT v.data, v.hora, c.nome
FROM venda v LEFT JOIN cliente c 
		ON v.codclie = c.codigo

-- 4)
SELECT p.nome
FROM produto p
WHERE NOT EXISTS (SELECT *
				FROM venda v JOIN produtoVendido pv
				ON v.numero = pv.numero
				WHERE v.data >= '01-01-2004' AND
				v.data <= '31-12-2007' AND p.codigo = pv.codProd)

-- 5)
SELECT DISTINCT p.nome
FROM produto p JOIN produtoVendido pv
	ON p.codigo = pv.codProd
WHERE pv.valor < p.preco


-- 6)

 