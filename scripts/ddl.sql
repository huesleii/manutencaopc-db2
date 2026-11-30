CREATE TABLE [cliente] (
  [cod_cliente]   int IDENTITY(1, 1),
  [nome]          varchar(100) NOT NULL,
  [cpf_cnpj]      varchar(14) NOT NULL,
  [telefone]      varchar(15),
  [email]         varchar(100),
  [cidade]        varchar(60),
  [data_cadastro] datetime2(0) NOT NULL CONSTRAINT [df_cliente_data_cadastro] DEFAULT (getdate()),
  CONSTRAINT [pk_cliente] PRIMARY KEY ([cod_cliente]),
  CONSTRAINT [uq_cliente_cpf_cnpj] UNIQUE ([cpf_cnpj])
)
GO

CREATE TABLE [funcionario] (
  [cod_funcionario] smallint IDENTITY(1, 1),
  [nome]            varchar(100) NOT NULL,
  [cpf]             char(11) NOT NULL,
  [funcao]          varchar(10) NOT NULL,
  [data_admissao]   date NOT NULL,
  [ativo]           bit NOT NULL CONSTRAINT [df_funcionario_ativo] DEFAULT (1),
  CONSTRAINT [pk_funcionario] PRIMARY KEY ([cod_funcionario]),
  CONSTRAINT [uq_funcionario_cpf] UNIQUE ([cpf]),
  CONSTRAINT [ck_funcionario_funcao] CHECK ([funcao] IN ('atendente', 'tecnico'))
)
GO

CREATE TABLE [tipo_equipamento] (
  [cod_tipo_equipamento] smallint IDENTITY(1, 1),
  [descricao]            varchar(40) NOT NULL,
  CONSTRAINT [pk_tipo_equipamento] PRIMARY KEY ([cod_tipo_equipamento]),
  CONSTRAINT [uq_tipo_equipamento_descricao] UNIQUE ([descricao])
)
GO

CREATE TABLE [marca] (
  [cod_marca] smallint IDENTITY(1, 1),
  [nome]      varchar(40) NOT NULL,
  CONSTRAINT [pk_marca] PRIMARY KEY ([cod_marca]),
  CONSTRAINT [uq_marca_nome] UNIQUE ([nome])
)
GO

CREATE TABLE [equipamento] (
  [cod_equipamento]      int IDENTITY(1, 1),
  [cod_cliente]          int NOT NULL,
  [cod_tipo_equipamento] smallint NOT NULL,
  [cod_marca]            smallint NOT NULL,
  [modelo]               varchar(60) NOT NULL,
  [numero_serie]         varchar(40),
  CONSTRAINT [pk_equipamento] PRIMARY KEY ([cod_equipamento])
)
GO

CREATE UNIQUE INDEX [uq_equipamento_numero_serie]
ON [equipamento] ([numero_serie])
WHERE [numero_serie] IS NOT NULL;
GO

CREATE TABLE [ordem_servico] (
  [cod_os]           int IDENTITY(1, 1),
  [cod_equipamento]  int NOT NULL,
  [cod_atendente]    smallint NOT NULL,
  [cod_tecnico]      smallint,
  [status]           varchar(20) NOT NULL CONSTRAINT [df_os_status] DEFAULT ('aberta'),
  [data_abertura]    datetime2(0) NOT NULL CONSTRAINT [df_os_data_abertura] DEFAULT (getdate()),
  [data_fechamento]  datetime2(0),
  [defeito_relatado] varchar(500) NOT NULL,
  [diagnostico]      varchar(500),
  [valor_total]      decimal(10, 2) NOT NULL CONSTRAINT [df_os_valor_total] DEFAULT (0),
  CONSTRAINT [pk_ordem_servico] PRIMARY KEY ([cod_os]),
  CONSTRAINT [ck_os_status] CHECK ([status] IN ('aberta', 'em analise', 'aguardando peca', 'concluida', 'cancelada')),
  CONSTRAINT [ck_os_valor_total] CHECK ([valor_total] >= 0),
  CONSTRAINT [ck_os_datas] CHECK ([data_fechamento] IS NULL OR [data_fechamento] >= [data_abertura])
)
GO

CREATE TABLE [historico_status_os] (
  [cod_historico]   int IDENTITY(1, 1),
  [cod_os]          int NOT NULL,
  [cod_funcionario] smallint NOT NULL,
  [status_anterior] varchar(20),
  [status_novo]     varchar(20) NOT NULL,
  [observacao]      varchar(255),
  [data_mudanca]    datetime2(0) NOT NULL CONSTRAINT [df_hist_data_mudanca] DEFAULT (getdate()),
  CONSTRAINT [pk_historico_status_os] PRIMARY KEY ([cod_historico]),
  CONSTRAINT [ck_hist_status_novo] CHECK ([status_novo] IN ('aberta', 'em analise', 'aguardando peca', 'concluida', 'cancelada')),
  CONSTRAINT [ck_hist_status_ant] CHECK ([status_anterior] IS NULL OR [status_anterior] IN ('aberta', 'em analise', 'aguardando peca', 'concluida', 'cancelada'))
)
GO

CREATE TABLE [servico] (
  [cod_servico]  smallint IDENTITY(1, 1),
  [nome]         varchar(80) NOT NULL,
  [valor_padrao] decimal(8, 2) NOT NULL,
  CONSTRAINT [pk_servico] PRIMARY KEY ([cod_servico]),
  CONSTRAINT [uq_servico_nome] UNIQUE ([nome]),
  CONSTRAINT [ck_servico_valor] CHECK ([valor_padrao] >= 0)
)
GO

CREATE TABLE [os_servico] (
  [cod_os]         int NOT NULL,
  [cod_servico]    smallint NOT NULL,
  [quantidade]     tinyint NOT NULL CONSTRAINT [df_os_servico_qtd] DEFAULT (1),
  [valor_unitario] decimal(8, 2) NOT NULL,
  CONSTRAINT [pk_os_servico] PRIMARY KEY ([cod_os], [cod_servico]),
  CONSTRAINT [ck_os_servico_qtd] CHECK ([quantidade] > 0),
  CONSTRAINT [ck_os_servico_valor] CHECK ([valor_unitario] >= 0)
)
GO

CREATE TABLE [fornecedor] (
  [cod_fornecedor] smallint IDENTITY(1, 1),
  [nome]           varchar(100) NOT NULL,
  [cnpj]           char(14) NOT NULL,
  [telefone]       varchar(15),
  CONSTRAINT [pk_fornecedor] PRIMARY KEY ([cod_fornecedor]),
  CONSTRAINT [uq_fornecedor_cnpj] UNIQUE ([cnpj])
)
GO

CREATE TABLE [peca] (
  [cod_peca]       int IDENTITY(1, 1),
  [cod_fornecedor] smallint NOT NULL,
  [nome]           varchar(80) NOT NULL,
  [preco_custo]    decimal(8, 2) NOT NULL,
  [preco_venda]    decimal(8, 2) NOT NULL,
  [qtd_estoque]    smallint NOT NULL CONSTRAINT [df_peca_qtd_estoque] DEFAULT (0),
  CONSTRAINT [pk_peca] PRIMARY KEY ([cod_peca]),
  CONSTRAINT [ck_peca_custo] CHECK ([preco_custo] >= 0),
  CONSTRAINT [ck_peca_venda] CHECK ([preco_venda] >= [preco_custo]),
  CONSTRAINT [ck_peca_estoque] CHECK ([qtd_estoque] >= 0)
)
GO

CREATE TABLE [os_peca] (
  [cod_os]         int NOT NULL,
  [cod_peca]       int NOT NULL,
  [quantidade]     smallint NOT NULL CONSTRAINT [df_os_peca_qtd] DEFAULT (1),
  [valor_unitario] decimal(8, 2) NOT NULL,
  CONSTRAINT [pk_os_peca] PRIMARY KEY ([cod_os], [cod_peca]),
  CONSTRAINT [ck_os_peca_qtd] CHECK ([quantidade] > 0),
  CONSTRAINT [ck_os_peca_valor] CHECK ([valor_unitario] >= 0)
)
GO

CREATE TABLE [pagamento] (
  [cod_pagamento]   int IDENTITY(1, 1),
  [cod_os]          int NOT NULL,
  [forma_pagamento] varchar(10) NOT NULL,
  [valor]           decimal(10, 2) NOT NULL,
  [data_pagamento]  datetime2(0) NOT NULL CONSTRAINT [df_pagamento_data] DEFAULT (getdate()),
  CONSTRAINT [pk_pagamento] PRIMARY KEY ([cod_pagamento]),
  CONSTRAINT [ck_pagamento_forma] CHECK ([forma_pagamento] IN ('dinheiro', 'pix', 'debito', 'credito', 'boleto')),
  CONSTRAINT [ck_pagamento_valor] CHECK ([valor] > 0)
)
GO

-- ============================================================================
-- CHAVES ESTRANGEIRAS (FOREIGN KEYS)
-- ============================================================================
ALTER TABLE [equipamento]
  ADD CONSTRAINT [fk_equipamento_cliente] FOREIGN KEY ([cod_cliente]) REFERENCES [cliente] ([cod_cliente]),
      CONSTRAINT [fk_equipamento_tipo] FOREIGN KEY ([cod_tipo_equipamento]) REFERENCES [tipo_equipamento] ([cod_tipo_equipamento]),
      CONSTRAINT [fk_equipamento_marca] FOREIGN KEY ([cod_marca]) REFERENCES [marca] ([cod_marca]);
GO

ALTER TABLE [ordem_servico]
  ADD CONSTRAINT [fk_os_equipamento] FOREIGN KEY ([cod_equipamento]) REFERENCES [equipamento] ([cod_equipamento]),
      CONSTRAINT [fk_os_atendente] FOREIGN KEY ([cod_atendente]) REFERENCES [funcionario] ([cod_funcionario]),
      CONSTRAINT [fk_os_tecnico] FOREIGN KEY ([cod_tecnico]) REFERENCES [funcionario] ([cod_funcionario]);
GO

ALTER TABLE [historico_status_os]
  ADD CONSTRAINT [fk_historico_os] FOREIGN KEY ([cod_os]) REFERENCES [ordem_servico] ([cod_os]),
      CONSTRAINT [fk_historico_funcionario] FOREIGN KEY ([cod_funcionario]) REFERENCES [funcionario] ([cod_funcionario]);
GO

ALTER TABLE [os_servico]
  ADD CONSTRAINT [fk_os_servico_os] FOREIGN KEY ([cod_os]) REFERENCES [ordem_servico] ([cod_os]),
      CONSTRAINT [fk_os_servico_servico] FOREIGN KEY ([cod_servico]) REFERENCES [servico] ([cod_servico]);
GO

ALTER TABLE [peca]
  ADD CONSTRAINT [fk_peca_fornecedor] FOREIGN KEY ([cod_fornecedor]) REFERENCES [fornecedor] ([cod_fornecedor]);
GO

ALTER TABLE [os_peca]
  ADD CONSTRAINT [fk_os_peca_os] FOREIGN KEY ([cod_os]) REFERENCES [ordem_servico] ([cod_os]),
      CONSTRAINT [fk_os_peca_peca] FOREIGN KEY ([cod_peca]) REFERENCES [peca] ([cod_peca]);
GO

ALTER TABLE [pagamento]
  ADD CONSTRAINT [fk_pagamento_os] FOREIGN KEY ([cod_os]) REFERENCES [ordem_servico] ([cod_os]);
GO


-- ÍNDICES NÃO-CLUSTERIZADOS — PERGUNTA DE NEGÓCIO 1
CREATE NONCLUSTERED INDEX [ix_ordem_servico_status]
ON [dbo].[ordem_servico] ([status]);
GO

CREATE NONCLUSTERED INDEX [ix_os_servico_cod_servico]
ON [dbo].[os_servico] ([cod_servico])
INCLUDE ([quantidade], [valor_unitario]);
GO
