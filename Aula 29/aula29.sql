-- 1. Nome das mães de partos naturais ocorridos em 12/05/1999
SELECT DISTINCT p.NomePac
FROM Parto pa
JOIN Paciente p ON pa.CodPacMae = p.CodPac
JOIN Paciente pb ON pa.CodPacBebe = pb.CodPac
WHERE pa.TipoParto = 'Natural'
  AND pb.DataNascPac = DATE '1999-05-12';

-- 2. Nomes dos pacientes nascidos após 2000 e que nunca foram internados
SELECT p.NomePac
FROM Paciente p
WHERE p.DataNascPac > DATE '2000-01-01'
  AND NOT EXISTS (
    SELECT 1
    FROM Internacao i
    WHERE i.CodPac = p.CodPac
  );

-- 3. Nome do paciente + data/hora de cada internação (mesmo se não tiver internação)
SELECT p.NomePac, i.DataHoraBaixa
FROM Paciente p
LEFT JOIN Internacao i ON i.CodPac = p.CodPac;

-- 4. Nome do paciente + data/hora de internações feitas após 2000 (pacientes sem internação também aparecem)
SELECT p.NomePac, i.DataHoraBaixa
FROM Paciente p
LEFT JOIN Internacao i 
  ON i.CodPac = p.CodPac AND i.DataHoraBaixa >= DATE '2000-01-01';

-- 5a. Pacientes que já ocuparam leitos (usando JOIN)
SELECT DISTINCT p.NomePac
FROM OcupaLeito o
JOIN Internacao i ON o.CodPac = i.CodPac AND o.NumeroIntern = i.NumeroIntern
JOIN Paciente p ON p.CodPac = i.CodPac;

-- 5b. Pacientes que já ocuparam leitos (usando subconsulta)
SELECT DISTINCT p.NomePac
FROM Paciente p
WHERE p.CodPac IN (
  SELECT i.CodPac
  FROM OcupaLeito o
  JOIN Internacao i ON o.CodPac = i.CodPac AND o.NumeroIntern = i.NumeroIntern
);

-- 6. Nome e tipo de leito de pacientes que foram mães
SELECT DISTINCT p.NomePac, l.TipoLeito
FROM Parto pa
JOIN Internacao i ON pa.CodPacMae = i.CodPac AND pa.NumeroInternMae = i.NumeroIntern
JOIN OcupaLeito o ON o.CodPac = i.CodPac AND o.NumeroIntern = i.NumeroIntern
JOIN Leito l ON o.NoLeito = l.NoLeito
JOIN Paciente p ON i.CodPac = p.CodPac;

-- 7. Lista de pacientes com nome, data de nascimento e tipo (Mãe ou Bebê)
SELECT p.NomePac, p.DataNascPac, 
       CASE 
         WHEN EXISTS (
           SELECT 1 
           FROM Parto pa 
           WHERE pa.CodPacMae = p.CodPac
         ) THEN 'Mãe'
         WHEN EXISTS (
           SELECT 1 
           FROM Parto pa 
           WHERE pa.CodPacBebe = p.CodPac
         ) THEN 'Bebe'
         ELSE NULL
       END AS Tipo
FROM Paciente p
WHERE EXISTS (
  SELECT 1 
  FROM Parto pa 
  WHERE pa.CodPacMae = p.CodPac OR pa.CodPacBebe = p.CodPac
);
