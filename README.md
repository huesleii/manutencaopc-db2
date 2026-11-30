# Sistema de Assistência Técnica de Informática

## Sobre o Projeto
Sistema de banco de dados relacional desenvolvido em SQL Server para gerenciar o fluxo de uma assistência técnica de informática. O projeto controla o cadastro de clientes, funcionários, fornecedores, equipamentos, estoque de peças, catálogo de serviços, abertura e encerramento de Ordens de Serviço (OS), histórico de alterações de status e pagamentos.

## Integrantes
- Hueslei Soratto Marcon
- Alexandre Silveira
- Ramon
- Guilherme

## Tabelas do Banco (13 Tabelas)
1. cliente
2. funcionario
3. tipo_equipamento
4. marca
5. equipamento
6. ordem_servico
7. historico_status_os
8. servico
9. os_servico
10. fornecedor
11. peca
12. os_peca
13. pagamento

## Normalização
O banco foi modelado respeitando as 3 Formas Normais (3FN), mas possui duas quebras intencionais por necessidade de regra de negócio, histórico e performance:

1. Coluna valor_unitario nas tabelas os_servico e os_peca
- Por que existe: Embora o preço atual já exista nas tabelas servico (valor_padrao) e peca (preco_venda), os preços sofrem reajustes ao longo do tempo. Armazenar o valor_unitario no momento em que o item é lançado na OS garante a integridade histórica e financeira, impedindo que um aumento futuro no catálogo altere o valor de ordens de serviço antigas já fechadas.

2. Coluna valor_total na tabela ordem_servico
- Por que existe: O valor total da OS é um dado derivado da soma de todos os serviços e peças vinculados a ela. Manter esse valor armazenado diretamente na ordem_servico evita que o banco precise recalcular joins e somatórios pesados em os_servico e os_peca toda vez que uma listagem, tela de consulta ou relatório financeiro for exibido.

## Objetos de Programabilidade

### 1. Function: fn_calcular_total_os
- O que faz: Recebe o código de uma Ordem de Serviço, soma o valor total dos serviços prestados com o valor total das peças utilizadas e retorna o valor total da OS.
- Por que existe: Centraliza a regra de cálculo financeiro dentro do banco de dados, evitando diferenças de valores entre consultas, relatórios e a aplicação.

### 2. Trigger: trg_historico_status_os
- O que faz: Dispara automaticamente após a inserção de uma nova OS ou alteração de status na tabela ordem_servico, gravando na tabela historico_status_os o status anterior, o status novo, o funcionário responsável e a data/hora da mudança.
- Por que existe: Garante auditoria e rastreabilidade automática de todas as movimentações da OS diretamente no banco, sem depender da aplicação para registrar o histórico.

### 3. Stored Procedure: sp_concluir_ordem_servico
- O que faz: Valida a OS, registra o diagnóstico técnico, atualiza o valor_total chamando a function fn_calcular_total_os, preenche a data de fechamento e muda o status para concluida dentro de uma transação.
- Por que existe: Garante que o fechamento de uma OS ocorra de forma atômica (tudo ou nada), impedindo que uma OS seja encerrada sem diagnóstico ou com valor total desatualizado.

## Perguntas de Negócio

### Pergunta 1 — Quanto dinheiro cada serviço do nosso catálogo (formatação, limpeza, reparo de placa, etc.) já gerou de receita nas ordens de serviço concluídas?

## Aplicação CRUD
- Tabela gerenciada: cliente
- Tecnologias utilizadas: Python (Flask), HTML/CSS (Bootstrap) e driver `pyodbc` para conexão com o SQL Server.
- Funcionalidades: Cadastro (Create), Listagem (Read), Edição (Update) e Exclusão (Delete) de clientes diretamente no banco de dados.

---

## Como Rodar em Outro PC

### 1. Pré-requisitos
1. **Python 3.10+** instalado.
2. Instalar as dependências do CRUD:
   ```bash
   pip install flask pyodbc
   ```
3. Instalar o **Microsoft ODBC Driver 18 for SQL Server** (ou Driver 17, ajustando o nome do driver em `crud/app.py`).

---

### 2. Configurar o Banco de Dados

Independente de usar Docker ou SQL Server local, crie um banco de dados (ex.: `teste_trab_final`) e execute os scripts da pasta `scripts/` **nesta ordem**:
1. `scripts/ddl.sql` (criação das tabelas e chaves estrangeiras)
2. `scripts/programabilidade.sql` (function, trigger e stored procedure)
3. `scripts/dml.sql` (carga inicial de dados)

#### Opção A: Usando SQL Server no Docker
1. Suba um container do SQL Server expondo a porta `1433`:
   ```bash
   docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=SuaSenhaForte123!" -p 1433:1433 --name sqlserver-local -d mcr.microsoft.com/mssql/server:2022-latest
   ```
2. Crie o banco e execute os scripts via SSMS, Azure Data Studio ou `sqlcmd` dentro do container.
3. Em `crud/app.py` (ou via variáveis de ambiente), configure a conexão SQL:
   - `DB_SERVER`: `localhost,1433`
   - `DB_DATABASE`: nome do banco criado (padrão no código: `teste_trab_final`)
   - `DB_USER`: `sa`
   - `DB_PASSWORD`: a senha definida no container
   - A `CONN_STR` já está configurada com `TrustServerCertificate=yes;` (obrigatório no ODBC Driver 18 com Docker).

#### Opção B: Usando SQL Server instalado no Windows (SQL Server / Express + SSMS)
1. Instale o SQL Server (Developer ou Express) e abra o **SSMS**.
2. Crie o banco de dados e execute os 3 scripts da pasta `scripts/` na ordem acima.
3. Ajuste a conexão em `crud/app.py`:
   - **Se usar Autenticação SQL (usuário e senha)**: mantenha o formato atual de `CONN_STR` e defina `DB_SERVER` (`localhost` ou `localhost\SQLEXPRESS`), `DB_DATABASE`, `DB_USER` e `DB_PASSWORD`.
   - **Se usar Autenticação do Windows**: substitua `UID`/`PWD` por `Trusted_Connection=yes;` na `CONN_STR` e ajuste `SERVER`:
     ```python
     SERVER = r"localhost\SQLEXPRESS"  # ou "localhost" se for instância padrão
     DATABASE = "teste_trab_final"     # nome do banco criado no SSMS

     CONN_STR = (
         f"DRIVER={{ODBC Driver 18 for SQL Server}};"
         f"SERVER={SERVER};"
         f"DATABASE={DATABASE};"
         f"Trusted_Connection=yes;"
         f"TrustServerCertificate=yes;"
     )
     ```
   *(Caso tenha o Driver 17 instalado em vez do 18, troque `ODBC Driver 18 for SQL Server` para `ODBC Driver 17 for SQL Server`.)*

---

### 3. Executar o CRUD
Na raiz do projeto, execute:
```bash
python crud/app.py
```
*(No Windows, se houver mais de uma versão do Python instalada, utilize `py -3.13 crud/app.py` ou a versão onde instalou o `flask` e o `pyodbc`.)*

Depois acesse no navegador: `http://127.0.0.1:5000`