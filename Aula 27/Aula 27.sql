-- 1) a) 
SELECT DISTINCT l.nome_local
FROM pessoa p, localidade l, uniao u
WHERE l.codigo_local = p.codigo_local_nasc AND
		p.codigo_uniao_pais = u.codigo_uniao AND
		p.data_de_nascimento = '12-12-1900' 
		AND u.data_uniao = '01-01-1900' 
-- 1) b)
SELECT DISTINCT l.nome_local
FROM pessoa p JOIN localidade l 
		ON p.codigo_local_nasc = l.codigo_local
		JOIN uniao u ON u.codigo_uniao = p.codigo_uniao_pais
WHERE p.data_de_nascimento = '12-12-1900' 
				AND u.data_uniao = '01-01-1900'


-- 2)
(SELECT DISTINCT l.codigo_local, l.nome_local
FROM localidade l)
EXCEPT 
(SELECT DISTINCT l.codigo_local, l.nome_local
FROM localidade l JOIN uniao u ON u.codigo_local = l.codigo_local)]

-- 3)
SELECT l.codigo_local, l.nome_local, e.cod_pessoa, e.nome, m.cod_pessoa
FROM localidade l LEFT JOIN pessoa e ON l.codigo_local = e.codigo_local_nasc AND e.sexo = 'F'
				  LEFT JOIN uniao u ON e.cod_pessoa = u.cod_pessoa_esposa
				  LEFT JOIN pessoa m ON m.cod_pessoa = u.cod_pessoa_marido

-- 4)
SELECT p.nome
FROM pessoa p JOIN localidade nasc ON p.codigo_local_nasc = nasc.codigo_local
			  JOIN localidade fal ON p.codigo_local_falec = fal.codigo_local
WHERE nasc.nome_local = fal.nome_local AND nasc.codigo_local <> fal.codigo_local

-- 5)
SELECT p.cod_pessoa
FROM pessoa p
WHERE NOT EXISTS (
    SELECT *
    FROM pessoa g
    JOIN localidade l ON g.codigo_local_nasc = l.codigo_local
    WHERE l.nome_local = 'Guanxuma'
      AND NOT EXISTS (
          SELECT *
          FROM uniao u
          WHERE u.cod_pessoa_marido = p.cod_pessoa
            AND u.cod_pessoa_esposa = g.cod_pessoa
      )
)


-- 6)
SELECT l.nome_local
FROM localidade l JOIN uniao u ON l.codigo_local = u.codigo_local
				  JOIN pessoa p ON p.codigo_uniao_pais = u.codigo_uniao
WHERE p.sexo = 'M' AND u.data_uniao = '01-07-1750'