import pandas as pd
import numpy as np
from faker import Faker
from datetime import datetime, timedelta
import random
from sqlalchemy import create_engine
import yaml

# Gerar dados
fake = Faker("pt_BR")
np.random.seed(42)

tipos_servico = [
    "Lavagem de estofados", "Lavagem de colchão", "Lavagem de sofá",
    "Higienização interna de carro", "Impermeabilização de tecido",
    "Reparo de estrutura", "Troca de espuma", "Troca de tecido"
]

formas_pagamento = ["Pix", "Dinheiro", "Cartão de crédito", "Transferência"]
status_pagamento = ["Pago", "Pendente", "Cancelado"]
cidades = ["Brasília", "Goiânia", "Anápolis", "Taguatinga", "Ceilândia"]

n = 1500
df = pd.DataFrame({
    "id_servico": range(1, n + 1),
    "data_servico": [datetime.today() for _ in range(n)],
    "cliente_nome": [fake.name() for _ in range(n)],
    "data_nascimento": [fake.date_of_birth(minimum_age=18, maximum_age=75) for _ in range(n)],
    "cpf": [fake.cpf() for _ in range(n)],
    "ddd": [fake.phone_number()[1:4] for _ in range(n)],
    "telefone": [fake.phone_number() for _ in range(n)],
    "email": [fake.email() for _ in range(n)],
    "uf": [fake.estado_sigla() for _ in range(n)],
    "numero_residencia": [fake.building_number() for _ in range(n)],
    "endereco": [fake.address() for _ in range(n)],
    "cidade": np.random.choice(cidades, size=n),
    "cep": [fake.postcode() for _ in range(n)],
    "tipo_servico": np.random.choice(tipos_servico, size=n),
    "descricao_servico": [fake.sentence(nb_words=6) for _ in range(n)],
    "valor_servico": np.round(np.random.uniform(150.0, 600.0, size=n), 2),
    "forma_pagamento": np.random.choice(formas_pagamento, size=n),
    "status_pagamento": np.random.choice(status_pagamento, size=n)
})

# Conexão com o banco
with open("config/config.yaml", "r", encoding="utf-8") as file:
    config = yaml.safe_load(file)["postgresql"]

conn_str = f"postgresql://{config['user']}:{config['password']}@{config['host']}:{config['port']}/{config['database']}?client_encoding=utf8"
engine = create_engine(conn_str)

# Inserir no banco
df.to_sql("t_servicos_raw", engine, if_exists="replace", index=False, schema="landing")
print("Dados atualizados de serviços carregados com sucesso no schema 'landing'!")