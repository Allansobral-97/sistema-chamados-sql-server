USE BancoSuporteTI;
GO

-- Adicionar uma coluna
ALTER TABLE Clientes
ADD cidade VARCHAR(50);

-- Atualizar um chamado
UPDATE Chamados
SET status = 'Em andamento'
WHERE id_chamado = 2;

-- Exemplo de exclusão
-- DELETE FROM Interacoes
-- WHERE id_interacao = 1;