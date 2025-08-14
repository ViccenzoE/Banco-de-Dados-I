-- 1)
SELECT mae.nomePac
FROM paciente mae JOIN parto p ON p.codPacMae = mae.CodPac
		       JOIN paciente bebe ON p.codPacBebe = bebe.CodPac
WHERE bebe.DataNascPac= '12/05/1999' AND p.TipoParto = 'Natural'

-- 2)
(SELECT p.NomePac
FROM Paciente p 
WHERE p.DataNascPac >= '01-01-2000')
EXCEPT
(SELECT p.NomePac
FROM Paciente p JOIN Internacao i ON p.CodPac = i.CodPac
WHERE p.DataNascPac >= '01-01-2000')

-- 3)
SELECT pac.NomePac, int.DataHoraBaixa
FROM paciente pac lEFT JOIN Internacao int 
	ON pac.CodPac = int.CodPac

-- 4)
SELECT pac.NomePac, int.DataHoraBaixa
FROM paciente pac LEFT JOIN interncao int
		ON pac.CodPac = int.CodPac
		AND int.DataHoraBaixa >= '01-01-2000'

-- 5)
SELECT pac.NomePac
FROM paciente pac JOIN OcupaLeito ol 
	ON pac.CodPac = ol.CodPac

-- 6)
SELECT pac.NomePac, l.TipoLeito
FROM paciente pac JOIN parto p 
	ON pac.CodPac = p.CodPacMae
	JOIN OcupaLeito ol ON ol.codPac = pac.CodPac
	JOIN leito l ON ol.NoLeito = l.NoLeito

-- 7)
SELECT p.nomePac, p.DataNascPac, 'Mae' as tipo
FROM paciente p JOIN parto pr ON p.codpac = pr.codpacmae
UNION
SELECT p.nomePac, p.DataNascPac, 'Bebe' as tipo
FROM paciente p JOIN parto pr ON p.codpac = pr.codpacbebe