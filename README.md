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