-- 1 FUNCTION: Soma o valor dos servicos e das pecas de uma Ordem de Servico

CREATE OR ALTER FUNCTION [dbo].[fn_calcular_total_os] (@cod_os INT)
RETURNS DECIMAL(10, 2)
AS
BEGIN
    DECLARE @total_servicos DECIMAL(10, 2);
    DECLARE @total_pecas DECIMAL(10, 2);

    SELECT @total_servicos = ISNULL(SUM([quantidade] * [valor_unitario]), 0)
    FROM [os_servico]
    WHERE [cod_os] = @cod_os;

    SELECT @total_pecas = ISNULL(SUM([quantidade] * [valor_unitario]), 0)
    FROM [os_peca]
    WHERE [cod_os] = @cod_os;

    RETURN @total_servicos + @total_pecas;
END;
GO

-- 2 TRIGGER: Grava no historico sempre que uma OS e aberta ou muda de status

CREATE OR ALTER TRIGGER [dbo].[trg_historico_status_os]
ON [ordem_servico]
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Caso 1: Nova OS aberta (INSERT -> nao existe registro na tabela virtual deleted)
    IF NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO [historico_status_os] ([cod_os], [cod_funcionario], [status_anterior], [status_novo], [observacao])
        SELECT
            i.[cod_os],
            COALESCE(i.[cod_tecnico], i.[cod_atendente]),
            NULL,
            i.[status],
            'OS aberta no sistema.'
        FROM inserted i;
    END
    -- Caso 2: Atualizacao de OS (UPDATE -> grava somente se o status mudou)
    ELSE IF UPDATE([status])
    BEGIN
        INSERT INTO [historico_status_os] ([cod_os], [cod_funcionario], [status_anterior], [status_novo], [observacao])
        SELECT
            i.[cod_os],
            COALESCE(i.[cod_tecnico], i.[cod_atendente]),
            d.[status],
            i.[status],
            'Status alterado de ' + d.[status] + ' para ' + i.[status] + '.'
        FROM inserted i
        INNER JOIN deleted d ON i.[cod_os] = d.[cod_os]
        WHERE i.[status] <> d.[status];
    END
END;
GO

-- 3 STORED PROCEDURE: Conclui uma OS, calcula o valor total e preenche diagnostico

CREATE OR ALTER PROCEDURE [dbo].[sp_concluir_ordem_servico]
    @cod_os INT,
    @cod_tecnico SMALLINT,
    @diagnostico VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @valor_final DECIMAL(10, 2);

    -- Chama a Function para calcular o total da OS (servicos + pecas)
    SET @valor_final = [dbo].[fn_calcular_total_os](@cod_os);

    -- Atualiza a OS (dispara automaticamente a Trigger trg_historico_status_os)
    UPDATE [ordem_servico]
    SET [cod_tecnico] = @cod_tecnico,
        [status] = 'concluida',
        [diagnostico] = @diagnostico,
        [data_fechamento] = GETDATE(),
        [valor_total] = @valor_final
    WHERE [cod_os] = @cod_os;
END;
GO

-- 1 Testa a Function
SELECT [dbo].[fn_calcular_total_os](1) AS Total_OS_1;

-- 2 Testa a Procedure, conclui a OS 13 e dispara a Trigger automaticamente
EXEC [dbo].[sp_concluir_ordem_servico] 
    @cod_os = 13, 
    @cod_tecnico = 12, 
    @diagnostico = 'Conector USB-C substituído e testado.';

-- 3 Confere se a Trigger gravou a mudança de status da OS 13 no histórico
SELECT * FROM [historico_status_os] WHERE [cod_os] = 13;