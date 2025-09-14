CREATE TABLE curated.t_servicos AS
SELECT
    id_servico,
    cliente_nome,
    cpf,
	data_nascimento,
    email,
    cidade,
    uf,
    cep,
    tipo_servico,
    descricao_servico,
    valor_servico,
    forma_pagamento,
    status_pagamento,
    ddd,
    telefone,
    tipo_telefone,
    ano_servico,
	mes_servico,
	dia_servico
FROM staging.t_servicos_raw
WHERE cpf IS NOT NULL
  AND LENGTH(cpf) = 11
  AND telefone IS NOT NULL
  AND LENGTH(REGEXP_REPLACE(telefone, '\D', '', 'g')) >= 8;

  SELECT * FROM curated.t_servicos
  order by id_servico