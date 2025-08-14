-- b) 1- Linhas separadas
CREATE TABLE cidade 
(
	codigo integer not null,
	nome varchar(40),
	uf char(2),
	regiao varchar(15),
	CONSTRAINT pk_cidade PRIMARY KEY (codigo)
);

-- b) 2- Mesma linha
CREATE TABLE cidade
(
	codigo integer NOT NULL PRIMARY KEY,
	nome varchar(40),
	uf char(2), 
	regiao varchar(15)	
);

-- c) 1-
CREATE TABLE professor
(
	codigo integer NOT NULL PRIMARY KEY,
	nome varchar(40),
	rg integer NOT NULL UNIQUE,
	sexo char(1) DEFAULT 'M' CHECK (sexo in ('M','F')),
	codCid integer,
	CONSTRAINT fk_moradia FOREIGN KEY (codCid) REFERENCES cidade (codigo)
);

-- c) 2-
CREATE TABLE aluno
(
	codigo INTEGER NOT NULL PRIMARY KEY,
	nome VARCHAR (40),
	dtaNasc DATE,
	sexo char (1) DEFAULT 'M' CHECK (sexo in ('M', 'F')),
	rg INTEGER NOT NULL UNIQUE,
	codCid INTEGER NOT NULL,
	CONSTRAINT fk_aluno_moradia FOREIGN KEY (codCid) REFERENCES cidade (codigo)
);

-- d)
CREATE TABLE aula
(
	codAlu INTEGER NOT NULL,
	CONSTRAINT fkp_codAlu_aula FOREIGN KEY (codAlu) REFERENCES aluno (codigo),
	codProf INTEGER NOT NULL,
	CONSTRAINT fpk_codProf_aula FOREIGN KEY (codProf) REFERENCES professor (codigo),
	dtaInicio DATE NOT NULL,
	dtaFim DATE,
	PRIMARY KEY (codAlu, codProf, dtaInicio)
);

-- d)
CREATE TABLE rendimento
(
	codAlu INTEGER NOT NULL,
	codProf INTEGER NOT NULL,
	dtaInicio DATE NOT NULL,
	observacoes VARCHAR (40),
	aproveitamento VARCHAR (10) NOT NULL DEFAULT 'Excelente' 
				CHECK (aproveitamento in ('Excelente', 'Bom', 'Ruim')),

	PRIMARY KEY (codAlu, codProf, dtaInicio),
	
	CONSTRAINT fk_rendimento_aula 
			FOREIGN KEY (codAlu, codProf, dtaInicio) REFERENCES aula (codAlu, codProf, dtaInicio)
);

-- 2) a)
ALTER TABLE aluno
	ADD contato VARCHAR (40);

-- 2) b)
ALTER TABLE cidade
	ALTER COLUMN uf SET DEFAULT 'SC',
	DROP COLUMN regiao,
	ADD COLUMN regiao_nacional VARCHAR (20);

-- 3)
INSERT INTO cidade VALUES (1, 'Passo Fundo', 'RS', 'Sul');
INSERT INTO cidade VALUES (2, 'Floripa', 'SC', 'Sul');
INSERT INTO cidade VALUES (3, 'Carazinho', 'RS', 'Sul');
INSERT INTO cidade VALUES (4, 'Pontao', 'RS', 'Sul');

INSERT INTO aluno VALUES (1, 'Caio', '06/05/2002', 'M', 112230, 1);
INSERT INTO aluno VALUES (2, 'Dani', '02/04/2000', 'F', 112130, 3);

INSERT INTO professor VALUES (1, 'Walter', 12314, 'M', 1);
INSERT INTO professor VALUES (2, 'Ana', 14314, 'F', 2);

INSERT INTO aula VALUES (1, 1, '03-02-20022', '03-02-2004');
INSERT INTO aula VALUES (2, 2, '03-02-2002', '04-05-2010');

INSERT INTO rendimento VALUES (1, 1, '03-02-20022', 'estranho', 'Ruim');
INSERT INTO rendimento VALUES (2, 2, '03-02-2002', 'top', 'Bom');

SELECT *
FROM cidade;

UPDATE cidade
	SET uf = 'RJ' WHERE uf = 'SC';

DELETE FROM cidade
	WHERE nome = 'Pontao';