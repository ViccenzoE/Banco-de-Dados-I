-- 1)
SELECT ms.NomeModulo, ms.NoModulo
FROM ModuloSoftware ms
WHERE NOT EXISTS 
			(SELECT *
			FROM Configuracao c
			WHERE c.NoModulo = ms.NoModulo)

-- 2)
SELECT 
	app.NoAplicativo, 
	app.NomeAplicativo, 
	vers.NoVersao, 
	vers.DataLiberacao, 
	conf.NoModulo
FROM Aplicativo app 
LEFT JOIN Versao vers 
	ON app.NoAplicativo = vers.NoAplicativo
LEFT JOIN Configuracao conf 
	ON conf.NoAplicativo = vers.NoAplicativo
	AND conf.NoVersao = vers.NoVersao

-- 3)
-- a) 
SELECT COUNT(*)
FROM ModuloSoftware msf
WHERE msf.NoModuloPai IS NOT NULL

-- b)
SELECT COUNT(DISTINCT vs.NoAplicativo)
FROM Versao vs

-- 4)
CREATE VIEW apps AS
SELECT app.NomeAplicativo, vs.NoVersao
FROM Aplicativo app LEFT JOIN Versao vs
		ON app.NoAplicativo = vs.NoAplicativo
		AND vs.DataLiberacao = '01-01-2004'


-- 5)
SELECT pai.NomeModulo, filho.NomeModulo
FROM ModuloSoftware pai JOIN ModuloSoftware filho
		ON pai.NoModulo = filho.NoModuloPai


-- 6)
SELECT a.NoAplicativo AS Nome, 
		v.NoVersao AS Versao, 
		CASE 
			WHEN p.nomePais = 'Brasil' THEN 'Nacional'
			ELSE 'Importado' 
		END AS Origem
FROM Aplicativo a JOIN Versao v 
	ON a.NoAplicativo = v.NoAplicativo
	JOIN Pais p ON p.noPais = a.noPais
	
