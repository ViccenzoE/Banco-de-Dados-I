-- 1)
SELECT COUNT(*)
FROM medico m JOIN consulta c ON m.codigo = c.codMed
WHERE c.data < '01-09-2005'

-- 2)
SELECT SUM(valor)
FROM consulta

-- 3)
SELECT m.codigo, m.nome, m.CRM, COUNT(*)
FROM medico m JOIN consulta c ON m.codigo = c.codMed
WHERE c.data BETWEEN '01-01-2006' and '31-12-2006'
GROUP BY m.codigo, m.nome, m.CRM
ORDER BY m.nome

-- 4)
SELECT c.data, c.hora, m.nome, p.nome
FROM consulta c JOIN medico m ON c.codMed = m.codigo
	JOIN medEsp me ON me.codMed = m.codigo
	JOIN especializacao e ON me.codEsp = e.codigo
	JOIN paciente p ON p.codigo = c.codPac
WHERE p.idade < 18 AND e.nome = 'Pediatria'
ORDER BY c.data, c.hora

-- 5)
SELECT c.data, SUM (c.valor)
FROM consulta c
GROUP BY c.data
HAVING SUM (c.valor) > 100.000

-- 6)
SELECT c.nome, COUNT (p.codigo)
FROM cidade c JOIN paciente p ON c.codigo = p.codCid
GROUP BY c.codigo, c.nome
ORDER BY c.nome DESC

-- 7)
SELECT m.descricao, COUNT (cm.codMedica)
FROM cons_medicame cm JOIN medicamento m 
	ON cm.codMedica = m.codigo
GROUP BY m.descricao
HAVING COUNT (cm.codMedica) > 1
ORDER BY m.descricao


--8)
SELECT e.nome, m.nome
FROM medEsp me JOIN especializacao e 
	ON me.codEsp = e.codigo
	JOIN medico m ON me.codMed = m.codigo
WHERE m.CRM = '23453'
GROUP BY e.nome, m.nome
ORDER BY e.nome DESC

-- 9)
SELECT DISTINCT m.codigo, m.nome, m.CRM
FROM medico m JOIN consulta c ON c.codMed = m.codigo
ORDER BY m.CRM DESC

-- 10)
SELECT m.nome, COUNT(c.codMed)
FROM medico m JOIN consulta c ON m.codigo = c.codMed
GROUP BY m.nome, c.codMed
HAVING COUNT(C.HORA) > 1

-- 11)
SELECT me.descricao, COUNT(me.codigo)
FROM medicamento me JOIN cons_medicame cm
	ON me.codigo = cm.codMedica
GROUP BY me.descricao, me.codigo
ORDER BY me.descricao

-- 12)
SELECT c.data, COUNT(c.codPac)
FROM consulta c JOIN paciente p ON c.codPac = p.codigo
WHERE p.idade < 25
GROUP BY c.data

-- 13)
SELECT c.nome, COUNT(p.codCid)
FROM cidade c JOIN paciente p ON c.codigo = p.codCid
GROUP BY c.nome, p.codCid
HAVING COUNT(p.codCid) > 1
ORDER BY c.nome DESC

-- 14) 
SELECT c.nome, COUNT(p.codCid)
FROM cidade c JOIN paciente p ON c.codigo = p.codCid
WHERE c.nome LIKE 'C%'
GROUP BY c.nome
ORDER BY c.nome DESC

-- 15)
SELECT m.nome, COUNT(c.codMed)
FROM medico m JOIN consulta c ON m.codigo = c.codMed
WHERE m.nome LIKE 'P%' OR m.nome LIKE 'C%'
GROUP BY m.nome