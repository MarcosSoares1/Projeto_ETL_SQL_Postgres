--APARTIR DAQUI VAMOS CRIAR A TABELA staging 'PRATA' E TRABALHARMOS A ARQUITETURA MEDALHAO 
CREATE TABLE staging.t_servicos_raw AS
SELECT
    id_servico,
	data_nascimento,
    cliente_nome,
	cpf,
	ddd,
	telefone,
    email,
    cidade,
    uf,
    cep,
	data_servico,
    tipo_servico,
    descricao_servico,
    valor_servico,
    forma_pagamento,
    status_pagamento
    -- Extração e limpeza
    --SUBSTRING(telefone FROM '^\(?(\d{2,3})\)?') AS ddd,
    --REGEXP_REPLACE(telefone, '^\(?\d{2,3}\)?\s*', '') AS telefone,
    --LPAD(SUBSTRING(telefone FROM '^\(?(\d{2,3})\)?'), 3, '0') AS ddd_padronizado
    
FROM landing.t_servicos_raw;
