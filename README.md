# Arquitetura Medalhão - Serviços

Este projeto implementa uma arquitetura de dados em camadas (Bronze, Prata, Ouro) para tratamento e organização de registros de serviços. Utilizamos PostgreSQL para ingestão, limpeza e estruturação dos dados, com foco em qualidade e preparação para análises futuras.

## Camadas
- **Landing (Bronze):** dados crus
- **Staging (Prata):** dados tratados e enriquecidos
- **Curated (Ouro):** dados prontos para consumo analítico

## Tratamentos aplicados
- Limpeza de CPF e telefone
- Extração de DDD
- Classificação de tipo de telefone
- Padronização de datas 

## Autor
Marcos Soares — Brasília, DF


## 🧠 Aprendizados e Erros Comuns - BASTIDORES 

Durante a construção da arquitetura medalhão para tratamento de dados de serviços, enfrentei diversos desafios técnicos e lógicos que me ensinaram bastante. Aqui estão alguns dos principais momentos que marcaram o processo:

### 🔌 Conexão com o banco de dados
- **Erro clássico:** `FATAL: password authentication failed for user "postgres"`
- **Aprendizado:** Verificar se o `pg_hba.conf` está configurado corretamente e se o usuário tem permissão no banco.

### 🧾 Sintaxe SQL
- **Erro:** `syntax error at or near ";"` por esquecer de fechar aspas ou parênteses.
- **Aprendizado:** Sempre revisar a estrutura da query, especialmente em comandos `UPDATE` e `CASE`.

### ⚠️ Atualizações perigosas
- **Erro:** Executar `UPDATE` sem `WHERE`, quase atualizando todas as 1500 linhas.
- **Aprendizado:** Nunca execute um `UPDATE` sem antes testar com `SELECT` e garantir que o filtro está correto.

### 📞 Tratamento de telefone
- **Erro:** Usar `REGEXP_REPLACE` para limpar tudo, inclusive parênteses e hífens que eu queria manter.
- **Aprendizado:** Entender bem a expressão regular e aplicar apenas sobre os caracteres desejados.

### 🧼 Limpeza de CPF
- **Erro:** Remover traços e pontos, mas esquecer de validar o tamanho final.
- **Aprendizado:** Após limpar, sempre validar se o CPF tem 11 dígitos antes de seguir para a camada curated.

### 🗃️ Organização de staging
- **Erro:** Misturar dados crus com tratados no mesmo schema.
- **Aprendizado:** Manter o staging como zona de transformação, com separação clara entre landing e curated.

