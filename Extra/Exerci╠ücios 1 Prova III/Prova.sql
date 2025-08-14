-- 1)
SELECT  r.Nome, v.data, COUNT(*) AS QuantidadeVendas
FROM revendedora r JOIN venda v
	ON r.codigo = v.codRev
	JOIN consumidor c ON v.codCon = c.codigo
	JOIN cidade ci ON c.codCid = ci.codigo
WHERE ci.uf = 'SC'
GROUP BY r.Nome, v.data

-- 2)
SELECT p.descricao, COUNT(p.codigo) AS qtdVezes
FROM procedimento p JOIN proc_venda pv
		ON p.codigo = pv.codPro
WHERE pv.data >= '01-01-2010' AND pv.data <= '31-12-2010'
GROUP BY p.descricao
HAVING COUNT(p.codigo) = (
						SELECT MIN(contador)
						FROM (
							SELECT COUNT(*) AS contador
							FROM proc_venda pv
							WHERE pv.data >= '01-01-2010' AND pv.data <= '31-12-2010'
							GROUP BY codPro
						)
)


-- 3)
SELECT p.descricao 
FROM procedimento p
WHERE NOT EXISTS (
	SELECT *
	FROM venda v
	WHERE NOT EXISTS (
		SELECT *
		FROM proc_venda pv
		WHERE pv.codRev = v.codRev AND
			  pv.codCon = v.codCon AND
			  pv.codAut = v.codAut AND
			  pv.data = v.data AND
			  pv.codPro = p.codigo
	)
) 

-- 4)
SELECT r.nome, r.proprietario
FROM revendedora r

EXCEPT

SELECT r.nome, r.proprietario
FROM revendedora r 
JOIN venda v
	ON r.codigo = v.codRev
	JOIN consumidor c ON c.codigo = v.codCon
	JOIN cidade cd ON cd.codigo = c.codCid
WHERE cd.nome = 'Floripa' AND v.data >= '01-10-2010' AND v.data <= '01-11-2010'


-- 5)
SELECT r.nome, r.proprietario, SUM(v.valor)
FROM revendedora r LEFT OUTER JOIN venda v 
	ON v.codRev = r.codigo
	AND v.data >= '01-01-2008' AND v.data <= '31-12-2008'
GROUP BY r.nome, r.proprietario

-- 6)
-- O operador UNION une dois conjuntos (no caso tabelas)
-- que tenham os mesmo atributos projetados. A diferença
-- para o union all é o primeiro remove registros duplicados
-- enquanto o segundo não (all).
-- Exemplo com UNION: Obter a lista dos nomes dos revendedores
-- e consumidores sem repetição
SELECT nome FROM revendedora
UNION 
SELECT nome FROM consumidor;

-- 7) LETRA B

-- 8) LETRA B
