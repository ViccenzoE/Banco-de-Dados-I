-- ===============================
-- 1. Nome da revendedora, data e total de unidades vendidas para consumidores de SC
-- ===============================
SELECT r.Nome, v.Data, COUNT(*) AS QtdVendida
FROM Venda v
JOIN Revendedora r ON r.codigo = v.codRev
JOIN Consumidor c ON c.codigo = v.codCon
JOIN Cidade ci ON ci.codigo = c.codCid
WHERE ci.uf = 'SC'
GROUP BY r.Nome, v.Data;

-- ===============================
-- 2. Procedimento menos efetuado em 2010 (descrição + quantidade)
-- ===============================
SELECT p.descricao, COUNT(*) AS qtd
FROM proc_venda pv
JOIN procedimento p ON p.codigo = pv.codPro
WHERE EXTRACT(YEAR FROM pv.Data) = 2010
GROUP BY p.descricao
HAVING COUNT(*) = (
    SELECT MIN(cont)
    FROM (
        SELECT COUNT(*) AS cont
        FROM proc_venda
        WHERE EXTRACT(YEAR FROM Data) = 2010
        GROUP BY codPro
    ) AS sub
);

-- ===============================
-- 3. Procedimentos efetuados em TODAS as vendas (usando apenas NOT EXISTS)
-- ===============================
SELECT p.descricao
FROM procedimento p
WHERE NOT EXISTS (
    SELECT *
    FROM venda v
    WHERE NOT EXISTS (
        SELECT *
        FROM proc_venda pv
        WHERE pv.codPro = p.codigo
          AND pv.codRev = v.codRev
          AND pv.codCon = v.codCon
          AND pv.codAut = v.codAut
          AND pv.Data = v.Data
    )
);

-- ===============================
-- 4. Revendedoras que NÃO venderam para clientes de Floripa entre 01/10/2010 e 01/11/2010
-- ===============================
SELECT r.Nome, r.Proprietario
FROM Revendedora r
WHERE NOT EXISTS (
    SELECT *
    FROM Venda v
    JOIN Consumidor c ON c.codigo = v.codCon
    JOIN Cidade ci ON ci.codigo = c.codCid
    WHERE v.codRev = r.codigo
      AND ci.nome = 'Floripa'
      AND v.Data BETWEEN DATE '2010-10-01' AND DATE '2010-11-01'
);

-- ===============================
-- 5. Nome, proprietário das revendedoras e valor total de vendas no ano de 2008
-- (mesmo as que não venderam aparecem)
-- ===============================
SELECT r.Nome, r.Proprietario, COALESCE(SUM(v.valor), 0) AS TotalVendas2008
FROM Revendedora r
LEFT JOIN Venda v ON v.codRev = r.codigo AND EXTRACT(YEAR FROM v.Data) = 2008
GROUP BY r.Nome, r.Proprietario;

-- ===============================
-- 6. UNION vs UNION ALL (explicação + exemplo)
-- ===============================
-- UNION remove duplicatas, UNION ALL mantém duplicatas.
-- Exemplo: obter modelos de automóveis fabricados no Brasil ou com preço acima de 100000

-- Enunciado: Mostrar todos os modelos fabricados no Brasil ou com preço acima de 100000
-- sem repetir nomes (UNION)
SELECT Modelo
FROM Automovel
WHERE Pais = 'Brasil'
UNION
SELECT Modelo
FROM Automovel
WHERE PrecoTabela > 100000;

-- Exemplo com UNION ALL (mantém duplicatas):
SELECT Modelo
FROM Automovel
WHERE Pais = 'Brasil'
UNION ALL
SELECT Modelo
FROM Automovel
WHERE PrecoTabela > 100000;

-- ===============================
-- 7. Alternativa correta: “Quantidade de consumidores que possuem cônjuge”
-- ===============================
-- Resposta correta:
SELECT COUNT(*)
FROM Consumidor
WHERE conjuge IS NOT NULL;

-- Letra correta: a) Nenhuma das alternativas está correta

-- ===============================
-- 8. Operadores possíveis no lugar de X na subconsulta com preços de automóveis de 2009
-- ===============================
-- Consulta original:
-- SELECT a.modelo
-- FROM automovel a
-- WHERE a.precoTabela X (
--     SELECT au.precoTabela
--     FROM automovel au
--     WHERE au.ano = '2009'
-- )

-- Alternativa correta:  
-- e) <, >, >=, <=, =, <>, > SOME, > ANY, > ALL, IN;
