-- PERGUNTA 1
-- Quanto dinheiro cada serviço do nosso catálogo (formatação, limpeza, reparo de
-- placa, etc.) já gerou de receita nas ordens de serviço concluídas?

SELECT
    s.cod_servico,
    s.nome AS servico,
    SUM(oss.quantidade) AS qtd_execucoes,
    SUM(oss.quantidade * oss.valor_unitario) AS receita_total
FROM dbo.servico s
INNER JOIN dbo.os_servico oss ON oss.cod_servico = s.cod_servico
INNER JOIN dbo.ordem_servico os ON os.cod_os = oss.cod_os
WHERE os.status = 'concluida'
GROUP BY s.cod_servico, s.nome
ORDER BY receita_total DESC;
GO
