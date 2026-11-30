-- ============================================================================
-- 1. CLIENTE (20 registros)
-- ============================================================================
INSERT INTO [cliente] ([nome], [cpf_cnpj], [telefone], [email], [cidade]) VALUES
('Lucas Henrique Silva', '11122233344', '48999010101', 'lucas.silva@email.com', 'Criciúma'),
('Mariana Costa Oliveira', '22233344455', '48999020202', 'mariana.costa@email.com', 'Urussanga'),
('Pedro Augusto Souza', '33344455566', '48999030303', 'pedro.souza@email.com', 'Içara'),
('Fernanda Lima Santos', '44455566677', '48999040404', 'fernanda.lima@email.com', 'Cocal do Sul'),
('Rafael Martins Pereira', '55566677788', '48999050505', 'rafael.martins@email.com', 'Criciúma'),
('Camila Rocha Almeida', '66677788899', '48999060606', 'camila.rocha@email.com', 'Orleans'),
('Bruno Carvalho Mendes', '77788899900', '48999070707', 'bruno.mendes@email.com', 'Lauro Müller'),
('Juliana Ferreira Gomes', '88899900011', '48999080808', 'juliana.gomes@email.com', 'Urussanga'),
('Thiago Ribeiro Barbosa', '99900011122', '48999090909', 'thiago.ribeiro@email.com', 'Forquilhinha'),
('Larissa Alves Cardoso', '10120230344', '48999101010', 'larissa.alves@email.com', 'Nova Veneza'),
('TechSul Soluções Ltda', '12345678000190', '4834331100', 'contato@techsul.com.br', 'Criciúma'),
('Metalúrgica Serra Geral SA', '23456789000101', '4834652200', 'ti@serrageral.com.br', 'Urussanga'),
('Clínica Vida & Saúde Ltda', '34567890000112', '4834373300', 'admin@vidasaude.com.br', 'Criciúma'),
('Supermercado Bom Preço', '45678901000123', '4834474400', 'suporte@bompreco.com.br', 'Cocal do Sul'),
('Contabilidade Exata Ltda', '56789012000134', '4834325500', 'fiscal@exatacontabil.com.br', 'Içara'),
('Transportadora SulCargas', '67890123000145', '4834656600', 'operacional@sulcargas.com.br', 'Urussanga'),
('Padaria Pão Quente ME', '78901234000156', '4834337700', 'financeiro@paoquente.com.br', 'Criciúma'),
('Escola Futuro Brilhante', '89012345000167', '4834668800', 'secretaria@futurobrilhante.edu.br', 'Orleans'),
('Auto Peças Rodovia Ltda', '90123456000178', '4834439900', 'vendas@autopecasrodovia.com.br', 'Forquilhinha'),
('Escritório Advocacia Mendes', '01234567000189', '4834380011', 'juridico@mendesadv.com.br', 'Criciúma');
GO

-- ============================================================================
-- 2. FUNCIONARIO (20 registros: 1 a 8 atendentes, 9 a 20 técnicos)
-- ============================================================================
INSERT INTO [funcionario] ([nome], [cpf], [funcao], [data_admissao], [ativo]) VALUES
('Ana Paula Borges', '12121212101', 'atendente', '2021-03-10', 1),
('Carlos Eduardo Matos', '12121212102', 'atendente', '2021-07-15', 1),
('Beatriz Nogueira Dias', '12121212103', 'atendente', '2022-01-20', 1),
('Rodrigo Tavares Pinto', '12121212104', 'atendente', '2022-05-02', 1),
('Patrícia Monteiro Cruz', '12121212105', 'atendente', '2023-02-14', 1),
('Felipe Andrade Teixeira', '12121212106', 'atendente', '2023-08-01', 1),
('Renata Vasconcelos Luz', '12121212107', 'atendente', '2024-04-10', 1),
('Gustavo Henrique Farias', '12121212108', 'atendente', '2020-11-05', 0),
('Diego Fernandes Lopes', '23232323209', 'tecnico', '2020-02-18', 1),
('Marcelo Batista Cunha', '23232323210', 'tecnico', '2020-09-12', 1),
('Vinícius Azevedo Rocha', '23232323211', 'tecnico', '2021-06-22', 1),
('André Luiz Correia', '23232323212', 'tecnico', '2021-11-30', 1),
('Leandro Moreira Duarte', '23232323213', 'tecnico', '2022-04-04', 1),
('Matheus Santana Ramos', '23232323214', 'tecnico', '2022-09-19', 1),
('Gabriel Coelho Rezende', '23232323215', 'tecnico', '2023-01-09', 1),
('Eduardo Pires Vieira', '23232323216', 'tecnico', '2023-06-15', 1),
('Ricardo Peixoto Moraes', '23232323217', 'tecnico', '2024-01-25', 1),
('Alexandre Siqueira Brito', '23232323218', 'tecnico', '2024-07-08', 1),
('Fábio Guimarães Castro', '23232323219', 'tecnico', '2025-02-03', 1),
('Henrique Medeiros Porto', '23232323220', 'tecnico', '2019-10-14', 0);
GO

-- ============================================================================
-- 3. TIPO_EQUIPAMENTO (20 registros)
-- ============================================================================
INSERT INTO [tipo_equipamento] ([descricao]) VALUES
('Notebook'),
('Desktop'),
('Impressora Laser'),
('Impressora Jato de Tinta'),
('Impressora Térmica'),
('Servidor Torre'),
('Servidor Rack'),
('Monitor LED'),
('Monitor Ultrawide'),
('All-in-One'),
('Nobreak'),
('Estabilizador'),
('Roteador Corporativo'),
('Switch Gerenciável'),
('Scanner de Mesa'),
('Workstation'),
('Mini PC'),
('Plotter'),
('Leitor de Código de Barras'),
('Tablet Corporativo');
GO

-- ============================================================================
-- 4. MARCA (20 registros)
-- ============================================================================
INSERT INTO [marca] ([nome]) VALUES
('Dell'),
('HP'),
('Lenovo'),
('Asus'),
('Acer'),
('Samsung'),
('LG'),
('Epson'),
('Brother'),
('Canon'),
('Apple'),
('MSI'),
('Gigabyte'),
('Positivo'),
('Avell'),
('APC'),
('SMS'),
('Cisco'),
('TP-Link'),
('Zebra');
GO

-- ============================================================================
-- 5. EQUIPAMENTO (20 registros)
-- ============================================================================
INSERT INTO [equipamento] ([cod_cliente], [cod_tipo_equipamento], [cod_marca], [modelo], [numero_serie]) VALUES
(1, 1, 1, 'Inspiron 15 3520', 'SN-DELL-00101'),
(2, 1, 3, 'IdeaPad 3i 15ITL6', 'SN-LNV-00102'),
(3, 2, 4, 'Custom Ryzen 5 / B550', 'SN-ASUS-00103'),
(4, 1, 5, 'Aspire 5 A515-57', 'SN-ACER-00104'),
(5, 8, 7, 'UltraGear 24GN60R', 'SN-LG-00105'),
(6, 1, 11, 'MacBook Air M1 2020', 'SN-APL-00106'),
(7, 2, 13, 'Desktop Core i7 / Z690', 'SN-GIGA-00107'),
(8, 4, 8, 'EcoTank L3250', 'SN-EPS-00108'),
(9, 1, 15, 'Storm BS Core i7', 'SN-AVL-00109'),
(10, 10, 6, 'All-in-One Pro 24', 'SN-SAM-00110'),
(11, 7, 1, 'PowerEdge R740', 'SN-DELL-00111'),
(12, 3, 2, 'LaserJet Pro M404dw', 'SN-HP-00112'),
(13, 1, 3, 'ThinkPad T14 Gen 3', 'SN-LNV-00113'),
(14, 5, 20, 'ZD220 Térmica', 'SN-ZBR-00114'),
(15, 11, 16, 'Smart-UPS 1500VA', 'SN-APC-00115'),
(16, 13, 18, 'RV340 Dual WAN', 'SN-CSC-00116'),
(17, 11, 17, 'Station II 1200VA', 'SN-SMS-00117'),
(18, 3, 9, 'HL-L2350DW', 'SN-BRT-00118'),
(19, 19, 20, 'Symbol LS2208', 'SN-ZBR-00119'),
(20, 16, 2, 'Z2 Tower G9', 'SN-HP-00120');
GO

-- ============================================================================
-- 6. ORDEM_SERVICO (20 registros)
-- ============================================================================
INSERT INTO [ordem_servico] ([cod_equipamento], [cod_atendente], [cod_tecnico], [status], [data_abertura], [data_fechamento], [defeito_relatado], [diagnostico], [valor_total]) VALUES
(1, 1, 9, 'concluida', '2026-10-01 08:30:00', '2026-10-02 16:00:00', 'Notebook não liga e não acende LED do carregador', 'Curto na linha de 19V e bateria em curto', 630.00),
(2, 2, 10, 'concluida', '2026-10-02 09:15:00', '2026-10-03 11:30:00', 'Sistema extremamente lento e travando ao abrir navegador', 'HD mecânico com bad blocks; substituído por SSD', 470.00),
(3, 1, 11, 'concluida', '2026-10-03 10:00:00', '2026-10-04 17:20:00', 'Desliga sozinho durante jogos pesados', 'Superaquecimento por pasta térmica ressecada e poeira', 180.00),
(4, 3, 12, 'concluida', '2026-10-05 14:10:00', '2026-10-07 15:00:00', 'Tela piscando e falhando ao mexer na tampa', 'Cabo flat LVDS partido na dobradiça', 340.00),
(5, 2, 13, 'concluida', '2026-10-06 11:00:00', '2026-10-08 10:45:00', 'Monitor não dá imagem, apenas luz de standby', 'Capacitores estufados na placa fonte interna', 260.00),
(6, 4, 9, 'concluida', '2026-10-08 09:00:00', '2026-10-10 18:00:00', 'Teclado com várias teclas falhando após respingo de café', 'Oxidação na malha do teclado; substituído topcase/teclado', 750.00),
(7, 5, 14, 'concluida', '2026-10-10 13:30:00', '2026-10-11 16:40:00', 'PC liga mas bipa 3 vezes e não dá vídeo', 'Módulo de memória RAM defeituoso no slot A2', 390.00),
(8, 3, 15, 'concluida', '2026-10-12 08:45:00', '2026-10-13 14:15:00', 'Impressora falhando a cor preta e manchando folhas', 'Cabeça de impressão entupida e almofadas saturadas', 230.00),
(9, 6, 10, 'concluida', '2026-10-14 15:20:00', '2026-10-16 17:00:00', 'Cooler fazendo barulho alto de raspagem', 'Rolamento da ventoinha GPU travado; feita troca do cooler', 310.00),
(10, 4, 16, 'concluida', '2026-10-15 10:10:00', '2026-10-17 11:50:00', 'Windows corrompido após queda de energia', 'Reinstalação limpa do SO e backup de arquivos', 200.00),
(11, 1, 11, 'concluida', '2026-10-18 08:00:00', '2026-10-20 19:00:00', 'Servidor emitindo alerta de falha no array RAID', 'Disco SAS #2 degradado; substituído e feito rebuild', 1450.00),
(12, 5, 15, 'concluida', '2026-10-20 14:00:00', '2026-10-22 15:30:00', 'Impressora atolando papel na saída constantemente', 'Película do fusor rasgada; substituído conjunto fusor', 520.00),
(13, 7, 12, 'aguardando peca', '2026-11-02 09:30:00', NULL, 'Conector USB-C de carga com mau contato', 'Necessária troca do conector USB-C soldado na placa', 290.00),
(14, 6, 17, 'aguardando peca', '2026-11-05 16:00:00', NULL, 'Impressão térmica saindo falhada no lado direito', 'Cabeça térmica desgastada; aguardando peça do fornecedor', 440.00),
(15, 2, 18, 'em analise', '2026-11-10 10:20:00', NULL, 'Nobreak não segura carga quando falta luz', 'Testando banco de baterias e inversor de saída', 0.00),
(16, 7, 13, 'em analise', '2026-11-14 11:40:00', NULL, 'Quedas intermitentes na porta WAN principal', 'Em bancada para testes de estresse e firmware', 0.00),
(17, 1, 19, 'aberta', '2026-11-25 08:50:00', NULL, 'Nobreak apitando continuamente mesmo com rede elétrica normal', NULL, 0.00),
(18, 3, NULL, 'aberta', '2026-11-28 14:30:00', NULL, 'Impressora puxando várias folhas de uma vez só', NULL, 0.00),
(19, 4, 14, 'cancelada', '2026-11-01 15:00:00', '2026-11-03 10:00:00', 'Leitor não lê códigos pequenos', 'Cabo rompido; cliente optou por comprar equipamento novo', 0.00),
(20, 5, 9, 'cancelada', '2026-11-04 09:10:00', '2026-11-06 16:30:00', 'Workstation não liga após raio próximo', 'Placa-mãe queimada sem viabilidade econômica de reparo', 0.00);
GO

-- ============================================================================
-- 7. HISTORICO_STATUS_OS (20 registros)
-- ============================================================================
INSERT INTO [historico_status_os] ([cod_os], [cod_funcionario], [status_anterior], [status_novo], [observacao], [data_mudanca]) VALUES
(1, 1, NULL, 'aberta', 'OS aberta no balcão', '2026-10-01 08:30:00'),
(1, 9, 'aberta', 'em analise', 'Iniciada análise da placa-mãe', '2026-10-01 10:00:00'),
(1, 9, 'em analise', 'concluida', 'Reparo na linha de 19V finalizado e testado', '2026-10-02 16:00:00'),
(2, 2, NULL, 'aberta', 'OS aberta no balcão', '2026-10-02 09:15:00'),
(2, 10, 'aberta', 'em analise', 'Diagnóstico de armazenamento iniciado', '2026-10-02 11:00:00'),
(2, 10, 'em analise', 'concluida', 'SSD instalado e sistema clonado', '2026-10-03 11:30:00'),
(4, 3, NULL, 'aberta', 'OS aberta no balcão', '2026-10-05 14:10:00'),
(4, 12, 'aberta', 'aguardando peca', 'Cabo flat solicitado ao fornecedor', '2026-10-05 17:00:00'),
(4, 12, 'aguardando peca', 'concluida', 'Cabo flat substituído com sucesso', '2026-10-07 15:00:00'),
(11, 1, NULL, 'aberta', 'Atendimento prioritário corporativo', '2026-10-18 08:00:00'),
(11, 11, 'aberta', 'em analise', 'Verificando controladora PERC e discos', '2026-10-18 09:30:00'),
(11, 11, 'em analise', 'concluida', 'Rebuild do RAID 5 concluído 100%', '2026-10-20 19:00:00'),
(13, 7, NULL, 'aberta', 'OS aberta no balcão', '2026-11-02 09:30:00'),
(13, 12, 'aberta', 'aguardando peca', 'Aguardando chegada do conector USB-C SMD', '2026-11-03 14:00:00'),
(14, 6, NULL, 'aberta', 'OS aberta no balcão', '2026-11-05 16:00:00'),
(14, 17, 'aberta', 'aguardando peca', 'Cabeça térmica Zebra encomendada', '2026-11-06 10:15:00'),
(15, 2, NULL, 'aberta', 'OS aberta no balcão', '2026-11-10 10:20:00'),
(15, 18, 'aberta', 'em analise', 'Iniciado teste de descarga das baterias', '2026-11-11 08:40:00'),
(19, 14, 'em analise', 'cancelada', 'Orçamento recusado pelo cliente', '2026-11-03 10:00:00'),
(20, 9, 'em analise', 'cancelada', 'Condenado por surto elétrico na placa', '2026-11-06 16:30:00');
GO

-- ============================================================================
-- 8. SERVICO (20 registros)
-- ============================================================================
INSERT INTO [servico] ([nome], [valor_padrao]) VALUES
('Formatação com Backup', 150.00),
('Formatação Simples sem Backup', 100.00),
('Limpeza Interna e Troca de Pasta Térmica', 130.00),
('Reparo em Placa-Mãe de Notebook', 350.00),
('Substituição de Tela / Cabo Flat', 160.00),
('Substituição de Teclado de Notebook', 140.00),
('Upgrade de SSD / Memória RAM', 80.00),
('Reparo de Placa Fonte de Monitor', 180.00),
('Limpeza de Cabeça de Impressão e Reset', 140.00),
('Troca de Conjunto Fusor Impressora Laser', 170.00),
('Rebuild e Configuração de Array RAID', 450.00),
('Troca de Cooler / Ventoinha', 110.00),
('Ressolda de Conector USB-C / DC Jack', 190.00),
('Troca de Cabeça Térmica Impressora', 140.00),
('Substituição de Bateria de Nobreak', 90.00),
('Configuração de Roteador / VPN Corporativa', 220.00),
('Remoção de Vírus e Otimização de Sistema', 110.00),
('Recuperação de Dados em HD/SSD', 400.00),
('Atualização de BIOS / Firmware', 95.00),
('Laudo Técnico Diagnóstico', 70.00);
GO

-- ============================================================================
-- 9. OS_SERVICO (20 registros)
-- ============================================================================
INSERT INTO [os_servico] ([cod_os], [cod_servico], [quantidade], [valor_unitario]) VALUES
(1, 4, 1, 350.00),
(2, 7, 1, 80.00),
(2, 1, 1, 150.00),
(3, 3, 1, 130.00),
(3, 19, 1, 50.00),
(4, 5, 1, 160.00),
(5, 8, 1, 180.00),
(6, 6, 1, 140.00),
(6, 3, 1, 130.00),
(7, 7, 1, 80.00),
(7, 17, 1, 110.00),
(8, 9, 1, 140.00),
(9, 12, 1, 110.00),
(9, 3, 1, 80.00),
(10, 1, 1, 150.00),
(10, 17, 1, 50.00),
(11, 11, 1, 450.00),
(12, 10, 1, 170.00),
(13, 13, 1, 190.00),
(14, 14, 1, 140.00);
GO

-- ============================================================================
-- 10. FORNECEDOR (20 registros)
-- ============================================================================
INSERT INTO [fornecedor] ([nome], [cnpj], [telefone]) VALUES
('Distribuidora InfoSul Atacado', '11111111000101', '4834310001'),
('AllNations Distribuidora TI', '22222222000102', '1140040002'),
('Ingram Micro Brasil Ltda', '33333333000103', '1130030003'),
('Oderço Distribuidora Eletrônicos', '44444444000104', '4430310004'),
('Aldo Componentes Ltda', '55555555000105', '4432610005'),
('NotebookParts Brasil', '66666666000106', '1132220006'),
('BringIT Comércio de Peças', '77777777000107', '4130150007'),
('ELGScreen Telas e Cabos', '88888888000108', '4832440008'),
('PrintSul Suprimentos e Fusores', '99999999000109', '5133440009'),
('ServerTech Enterprise Parts', '10101010000110', '1135550010'),
('Baterias Sul Energia Ltda', '12121212000111', '4834330011'),
('Componente Eletrônico SMD', '13131313000112', '1133310012'),
('ZebraParts Automação', '14141414000113', '1136660013'),
('Kingston Brasil Distribuição', '15151515000114', '1137770014'),
('CatarinaCabos e Conectores', '16161616000115', '4733220015'),
('MegaCooler Refrigeração PC', '17171717000116', '4134440016'),
('TonerMax Peças de Impressão', '18181818000117', '4834620017'),
('NetworkPro Telecom', '19191919000118', '1138880018'),
('GlobalChip Importadora', '20202020000119', '1139990019'),
('SulFerramentas e Insumos', '21212121000120', '4834390020');
GO

-- ============================================================================
-- 11. PECA (20 registros)
-- ============================================================================
INSERT INTO [peca] ([cod_fornecedor], [nome], [preco_custo], [preco_venda], [qtd_estoque]) VALUES
(6, 'Bateria Interna Dell Inspiron 42Wh', 160.00, 280.00, 12),
(14, 'SSD NVMe Kingston 500GB', 140.00, 240.00, 25),
(8, 'Cabo Flat LVDS Acer Aspire 5', 95.00, 180.00, 8),
(12, 'Kit Capacitores Eletrolíticos Fonte Monitor', 25.00, 80.00, 40),
(7, 'Teclado Retroiluminado MacBook Air M1', 290.00, 480.00, 5),
(14, 'Memória RAM DDR4 16GB 3200MHz', 120.00, 200.00, 18),
(9, 'Kit Almofadas Resíduo + Solução Limpeza Epson', 35.00, 90.00, 30),
(16, 'Cooler Ventoinha GPU Avell Storm', 65.00, 120.00, 10),
(10, 'HD SAS 1.2TB 10K RPM 2.5 Dell Enterprise', 620.00, 1000.00, 4),
(17, 'Unidade Fusora Completa HP M404dw', 210.00, 350.00, 6),
(12, 'Conector USB-C SMD 24 Pinos Lenovo', 30.00, 100.00, 20),
(13, 'Cabeça de Impressão Térmica Zebra ZD220', 180.00, 300.00, 7),
(11, 'Bateria Selada 12V 7Ah Nobreak', 65.00, 115.00, 35),
(8, 'Tela LED 15.6 Full HD IPS 30 Pinos', 280.00, 460.00, 9),
(1, 'Fonte ATX 600W 80 Plus Bronze', 190.00, 320.00, 14),
(20, 'Pasta Térmica Alta Condutividade (Seringa)', 18.00, 45.00, 50),
(17, 'Rolo Pick-up Tracionador Papel Brother', 40.00, 85.00, 15),
(6, 'Conector DC Jack Cabo Dell Inspiron', 35.00, 75.00, 16),
(2, 'SSD SATA 240GB', 90.00, 160.00, 22),
(18, 'Fonte Externa 12V 2A Roteador Cisco', 45.00, 90.00, 11);
GO

-- ============================================================================
-- 12. OS_PECA (20 registros)
-- ============================================================================
INSERT INTO [os_peca] ([cod_os], [cod_peca], [quantidade], [valor_unitario]) VALUES
(1, 1, 1, 280.00),
(2, 2, 1, 240.00),
(4, 3, 1, 180.00),
(5, 4, 1, 80.00),
(6, 5, 1, 480.00),
(7, 6, 1, 200.00),
(8, 7, 1, 90.00),
(9, 8, 1, 120.00),
(11, 9, 1, 1000.00),
(12, 10, 1, 350.00),
(13, 11, 1, 100.00),
(14, 12, 1, 300.00),
(1, 16, 1, 0.00),
(3, 16, 1, 0.00),
(6, 16, 1, 0.00),
(9, 16, 1, 0.00),
(15, 13, 2, 115.00),
(16, 20, 1, 90.00),
(18, 17, 1, 85.00),
(10, 19, 1, 0.00);
GO

-- ============================================================================
-- 13. PAGAMENTO (20 registros)
-- ============================================================================
INSERT INTO [pagamento] ([cod_os], [forma_pagamento], [valor], [data_pagamento]) VALUES
(1, 'pix', 630.00, '2026-10-02 16:15:00'),
(2, 'credito', 470.00, '2026-10-03 11:45:00'),
(3, 'dinheiro', 180.00, '2026-10-04 17:30:00'),
(4, 'debito', 340.00, '2026-10-07 15:10:00'),
(5, 'pix', 260.00, '2026-10-08 11:00:00'),
(6, 'credito', 500.00, '2026-10-10 18:10:00'),
(6, 'pix', 250.00, '2026-10-10 18:12:00'),
(7, 'debito', 390.00, '2026-10-11 16:50:00'),
(8, 'pix', 230.00, '2026-10-13 14:25:00'),
(9, 'credito', 310.00, '2026-10-16 17:15:00'),
(10, 'dinheiro', 200.00, '2026-10-17 12:00:00'),
(11, 'boleto', 1450.00, '2026-10-21 09:30:00'),
(12, 'boleto', 520.00, '2026-10-23 10:00:00'),
(1, 'pix', 50.00, '2026-10-02 16:20:00'),
(2, 'dinheiro', 30.00, '2026-10-03 11:50:00'),
(4, 'pix', 40.00, '2026-10-07 15:15:00'),
(7, 'pix', 20.00, '2026-10-11 16:55:00'),
(8, 'dinheiro', 15.00, '2026-10-13 14:30:00'),
(11, 'pix', 150.00, '2026-10-21 09:35:00'),
(12, 'credito', 80.00, '2026-10-23 10:05:00');
GO
