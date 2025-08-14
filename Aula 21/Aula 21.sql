-- 1)
SELECT nome, email, 'cliente' as categoria
FROM cliente
UNION
SELECT nome, email, 'funcionario'
FROM funcionario JOIN venda ON codigo = codfun
ORDER BY 3 desc

-- 2)
(SELECT codigo, nome
FROM cliente
UNION
SELECT codigo, nome
FROM funcionario)
EXCEPT
(SELECT codigo, nome
FROM cliente c JOIN venda v ON c.codigo = v.codclie
UNION
SELECT codigo, nome
FROM funcionario f JOIN venda v ON f.codigo = v.codfun)

-- 3)
SELECT nome, email
FROM cliente natural join ((SELECT codigo FROM cliente)
 INTERSECT
(SELECT codclie FROM venda WHERE tipo = 'A VISTA') ) TAB

-- 4)
SELECT nome
FROM produto NATURAL JOIN (SELECT codigo
 FROM produto
 EXCEPT
 SELECT codprod
 FROM produtovendido pv JOIN venda v ON pv.numero = v.numero
 WHERE data BETWEEN '01/01/2004' AND

-- 5)
SELECT T2.Nome
FROM (SELECT p.nome as Nome, p.preco as Preco
 FROM produto p
 EXCEPT
 SELECT p.nome, p.preco
 FROM produto p JOIN produtoVendido pv ON p.codigo = pv.codProd) as TAB2
 WHERE T2.Preco = (SELECT max(T1.Preco)
 FROM (SELECT p.nome as Nome, p.preco as Preco
 FROM produto p
EXCEPT
 SELECT p.nome, p.preco
 FROM produto p JOIN produtoVendido pv ON p.codigo =
pv.codProd) as T1)