-- Chamados com clientes, técnicos e categorias.

SELECT
    ch.id_chamado,
    ch.titulo,
    cl.nome AS cliente,
    te.nome AS tecnico,
    ca.nome AS categoria,
    ch.prioridade,
    ch.status
FROM Chamados AS ch
INNER JOIN Clientes AS cl
    ON ch.id_cliente = cl.id_cliente
LEFT JOIN Tecnicos AS te
    ON ch.id_tecnico = te.id_tecnico
INNER JOIN Categorias AS ca
    ON ch.id_categoria = ca.id_categoria
ORDER BY ch.id_chamado;

-- Quantidade por status dos chamados

SELECT
    status,
    COUNT(*) AS quantidade
FROM Chamados
GROUP BY status;

-- Chamados abertos em alta prioridade

SELECT *
FROM Chamados
WHERE status <> 'Fechado'
    AND prioridade = 'Alta'
ORDER BY data_abertura;

-- Tempo de resolução dos chamados em horas

SELECT
    id_chamado,
    titulo,
    DATEDIFF(HOUR, data_abertura, data_fechamento)
        AS horas_para_resolucao
FROM Chamados
WHERE status = 'Fechado';
