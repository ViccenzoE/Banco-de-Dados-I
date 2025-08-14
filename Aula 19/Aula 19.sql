-- 1)
SELECT *
FROM livro

-- 2)
SELECT *
FROM livro
WHERE idioma = 'Portugu�s'

-- 3)
SELECT *
FROM autor
WHERE nome like 'C%'

-- 4)
SELECT *
FROM cidade 
WHERE nome like 'S%' and (UF = 'RS' or UF = 'SP')

-- 5)
SELECT l.titulo AS titulo_livro, l.precoSugerido AS precoLivro
FROM livro l
WHERE l.precoSugerido > 100 AND l.titulo LIKE 'H%'

-- 6)
SELECT *
FROM autor
WHERE (dataNasc BETWEEN '01-01-1980' AND '31-12-1989') AND nome LIKE 'C%';

-- 7)
SELECT DISTINCT idioma
FROM livro

-- 8)
SELECT titulo
FROM livro
WHERE precoSugerido > 50

-- 9)
SELECT a.nome, c.nome, c.UF
FROM autor a JOIN cidade c ON a.codCid = c.codigo
WHERE a.dataNasc > '1970-01-01'

-- 10)
SELECT a.nome, l.titulo
FROM autor a JOIN autoria au ON a.codigo = au.codAut 
	JOIN livro l ON au.codLiv = l.codigo 
WHERE l.idioma = 'Portugu�s'

-- 11)
SELECT rev.alteracao
FROM revisao rev JOIN autoria au 
	ON rev.codAut = au.codAut 
	AND rev.codLiv = au.codLiv
WHERE au.data BETWEEN '01-01-2000' AND '31-12-2000'

-- 12)
SELECT l.titulo, a.nome, rev.nome, r.alteracao
FROM livro l JOIN autoria au ON l.codigo = au.codLiv 
	JOIN autor a ON a.codigo = au.codAut
	JOIN revisao r ON l.codigo = r.codLiv
	JOIN autor rev ON r.codRev = rev.codigo

-- 13)
SELECT l.titulo, l.precoSugerido
FROM livro l JOIN tipo t ON l.codTip = t.codigo
WHERE t.nome LIKE '%Literatura%'

-- 14)
SELECT a.nome, c.nome, c.UF
FROM autor a JOIN cidade c ON a.codCid = c.codigo
WHERE c.nome LIKE '%Floripa%' OR c.nome LIKE '%Marau%'