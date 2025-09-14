from sqlalchemy import create_engine
import yaml

with open("config/config.yaml", "r", encoding="utf-8") as file:
    config = yaml.safe_load(file)["postgresql"]

conn_str = f"postgresql://{config['user']}:{config['password']}@{config['host']}:{config['port']}/{config['database']}"
print("String de conexão:", conn_str)

engine = create_engine(conn_str)
with engine.connect() as conn:
    print("Conexão bem-sucedida!")