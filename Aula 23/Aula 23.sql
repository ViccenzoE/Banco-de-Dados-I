-- 1)
SELECT p.nome
FROM paciente p 
WHERE p.idade = (SELECT MIN(p.idade)
				FROM paciente p)


-- 2)
SELECT DISTINCT c.data, c.hora
FROM consulta c
WHERE c.valor = (SELECT MAX(valor)
				FROM consulta)


-- 3)


--4)
SELECT cs.data, cs.hora, cv.nome
FROM consulta cs LEFT JOIN convenio cv 
		ON cs.codconv = cv.codigo

-- 5) cons_medicame e consulta
SELECT c.data, c.hora, c.valor, cm.codmedica
FROM consulta c NATURAL JOIN cons_medicame cm
WHERE c.data BETWEEN '2005-01-01' AND '2005-12-31'

-- 6)
SELECT c.data, m.descricao
FROM consulta c LEFT JOIN cons_medicame cm 
		ON c.data = cm.data
		AND c.hora = cm.hora
		AND c.codPac = cm.codPac
		LEFT OUTER JOIN medicamento m 
		ON cm.codMedica = m.codigo
ORDER BY m.descricao

-- 7)
SELECT p.nome
FROM paciente p
WHERE p.idade > (SELECT MAX(p.idade)
				FROM paciente p JOIN cidade c 
				ON p.codCid = c.codigo
				WHERE c.nome = 'Cruz Alta')

-- 8)
SELECT *
FROM paciente NATURAL JOIN medico


-- 9)
SELECT m.nome, e.area
FROM medico m FULL OUTER JOIN medEsp me ON me.codMed = m.codigo
		FULL OUTER JOIN especializacao e ON me.codEsp = e.codigo


-- 10)
SELECT p.nome, c.data
FROM paciente p LEFT JOIN consulta c
		ON p.codigo = c.codPac
		AND c.data < '01-01-2007'

-- 11)
SELECT p.nome, p.email, p.idade, COUNT(c.codPac)
FROM paciente p LEFT JOIN consulta c
		ON p.codigo = c.codPac
GROUP BY p.nome, p.email, p.idade
ORDER BY COUNT(c.codPac)

-- 12)
SELECT p.nome, p.fone, SUM(c.valor)
FROM paciente p LEFT JOIN consulta c
		ON p.codigo = c.codPac
GROUP BY p.nome, p.fone
ORDER BY SUM(c.valor)