
SELECT ddd,telefone,tipo_telefone,* FROM staging.t_servicos_raw
where LENGTH (telefone) =10
	AND tipo_telefone <> 'Comercial'
	
--where telefone like '%-%' or telefone like '% %'

--where telefone like '+55%'
--where tipo_telefone <> 'comercial';
--WHERE telefone LIKE '0800%' OR telefone like '0300';
--where tipo_telefone not in ('Comercial','Residencial/Móvel')


--drop table staging.t_servicos_raw
--limpeza da coluna ddd populada fake --1500 linhas
UPDATE staging.t_servicos_raw
SET ddd = ''
WHERE ddd is not null

--limpeza da coluna telefone
UPDATE staging.tservicos_raw
SET telefone = REGEXP_REPLACE(telefone, '[\s\-\(\)]', '', 'g')
WHERE telefone IS NOT NULL;


--CRIAR COLUNA tipo_telefone 1500 linhas
ALTER TABLE staging.t_servicos_raw ADD COLUMN tipo_telefone TEXT;

UPDATE staging.t_servicos_raw
SET tipo_telefone = CASE
    WHEN telefone LIKE '0800%' or telefone like '0300%' THEN 'Comercial'
    WHEN ddd IS NOT NULL THEN 'Residencial/Móvel'
    ELSE 'Indefinido'
END;
--consulta do UPDATE
SELECT ddd,telefone,tipo_telefone,* FROM staging.t_servicos_raw
where tipo_telefone not in ('Comercial','Residencial/Móvel')

-- Extrair +55 referencia nacional (666 linhas)
UPDATE staging.t_servicos_raw
SET ddd = SUBSTRING(telefone FROM '^\+55\s*\(?(\d{2,3})\)?')
WHERE telefone like '%+55%';

-- Extrair DDD da COLUNA telefone
UPDATE staging.t_servicos_raw
SET ddd = SUBSTRING(telefone FROM '^\+55\s*\(?(\d{2,3})\)?');

-- Remover +55 e DDD do telefone --666
UPDATE staging.t_servicos_raw
SET telefone = REGEXP_REPLACE(telefone, '^\+55\s*\(?\d{2,3}\)?\s*', '')
WHERE telefone like '%+55%';

---TRATAMENTO CAMPO TELEFONE RETIRAR ESPACOS E TRAÇOS -1500 linhas
UPDATE staging.t_servicos_raw
SET telefone = REGEXP_REPLACE(telefone, '[\s\-\(\)]', '', 'g')
WHERE telefone IS NOT NULL;

--TRATAMENTO telefone retirando o ddd --746 linhas
SELECT ddd,telefone,tipo_telefone,* FROM staging.t_servicos_raw
where LENGTH (telefone) =10 or LENGTH (telefone) = 11
	AND tipo_telefone <> 'Comercial'

	UPDATE staging.t_servicos_raw 
SET ddd = CASE
    WHEN LENGTH(telefone) = 11 THEN SUBSTRING(telefone FROM 1 FOR 3)
    WHEN LENGTH(telefone) = 10 THEN SUBSTRING(telefone FROM 1 FOR 2)
    ELSE ddd
END
WHERE (LENGTH(telefone) = 10 OR LENGTH(telefone) = 11)
  AND tipo_telefone <> 'Comercial';

---tratamento coluna ddd --754 linhas
UPDATE staging.t_servicos_raw
set ddd = ''
where ddd is null

---Depois de extrair o DDD remover da coluna telefone --746 linhas
  UPDATE staging.t_servicos_raw
SET telefone = CASE
    WHEN LENGTH(telefone) = 11 THEN SUBSTRING(telefone FROM 4)
    WHEN LENGTH(telefone) = 10 THEN SUBSTRING(telefone FROM 3)
    ELSE telefone
END
WHERE (LENGTH(telefone) = 10 OR LENGTH(telefone) = 11)
  AND tipo_telefone <> 'Comercial';

  ---vamos tratar a coluna telefone e retirar o '0' do inicio
  SELECT ddd, telefone, tipo_telefone,* FROM staging.t_servicos_raw
  where ddd like '0%'
  
UPDATE staging.t_servicos_raw --402 linhas
SET ddd = RIGHT(ddd, LENGTH(ddd) - 1)
WHERE ddd LIKE '0%';


--AGORA VAMOS TRATAR A COLUNA data_servico CRIAR COLUNAS PARA MELHORAR CONSULTAS --1500 LINHAS

ALTER TABLE staging.t_servicos_raw ADD COLUMN ano_servico INT;
ALTER TABLE staging.t_servicos_raw ADD COLUMN mes_servico INT;
ALTER TABLE staging.t_servicos_raw ADD COLUMN dia_servico INT;

UPDATE staging.t_servicos_raw
SET ano_servico = EXTRACT(YEAR FROM data_servico),
    mes_servico = EXTRACT(MONTH FROM data_servico),
    dia_servico = EXTRACT(DAY FROM data_servico);

SELECT cpf, ano_servico, mes_servico, dia_servico, * FROM staging.t_servicos_raw

ALTER TABLE staging.t_servicos_raw
DROP COLUMN data_servico

---TRATAMENTO CAMPO cpf RETIRAR ESPACOS E TRAÇOS -1500 linhas
UPDATE staging.t_servicos_raw
SET cpf = REGEXP_REPLACE(cpf, '[\s\-\.]', '', 'g')
WHERE cpf IS NOT NULL;

SELECT cpf
FROM staging.t_servicos_raw
WHERE LENGTH(cpf) <> 11;

