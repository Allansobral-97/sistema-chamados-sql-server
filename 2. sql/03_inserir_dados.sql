USE BancoSuporteTI;
GO

-- Dados dos clientes

INSERT INTO Clientes (nome, email, telefone, empresa)
VALUES
    ('Mariana Alves', 'mariana.alves@email.com', '11987654321', 'Alves Comércio'),
    ('Lucas Mendes', 'lucas.mendes@email.com', '21976543210', 'Mendes Serviços'),
    ('Fernanda Rocha', 'fernanda.rocha@email.com', '41965432109', 'Rocha Contabilidade'),
    ('Carlos Souza', 'carlos.souza@email.com', '11954321098', 'Souza Transportes'),
    ('Juliana Lima', 'juliana.lima@email.com', '71943210987', 'Lima Tecnologia');

-- Dados dos técnicos

INSERT INTO Tecnicos (nome, email, especialidade, ativo)
VALUES
    ('André Martins', 'andre@suporteti.com', 'Redes', 1),
    ('Camila Ferreira', 'camila@suporteti,com', 'Sistemas', 1),
    ('Rafael Oliveira', 'rafael@suporteti.com', 'Bancos de dados', 1),
    ('Beatriz Santos', 'beatriz@suporteti.com', 'Hardware', 1);

-- Categorias

INSERT INTO Categorias (nome, descricao)
VALUES
    ('Acesso', 'Problemas com login, senha e permissões'),
    ('Sistema', 'Falhas ou comportamentos incorretos no sistema'),
    ('Rede', 'Problemas de internet e conectividade'),
    ('Hardware', 'Defeitos em equipamentos'),
    ('Banco de dados', 'Erros relacionados aos dados do sistema');

-- Chamados

INSERT INTO Chamados
    (titulo, descricao, prioridade, status, data_abertura,
     data_fechamento, id_cliente, id_tecnico, id_categoria)
VALUES
    ('Erro ao acessar o sistema',
     'O cliente não consegue entrar com sua senha.',
     'Alta', 'Em andamento', '2026-08-20T08:30:00',
     NULL, 1, 2, 1),

    ('Internet instável',
     'A conexão cai durante o expediente.',
     'Alta', 'Aberto', '2026-08-21T09:15:00',
     NULL, 2, 1, 3),

    ('Relatório não carrega',
     'O relatório de vendas apresenta tela em branco.',
     'Media', 'Fechado', '2026-08-22T10:00:00',
     '2026-08-22T15:30:00', 3, 2, 2),

    ('Computador não liga',
     'O equipamento não apresenta sinal de energia.',
     'Alta', 'Em andamento', '2026-08-23T13:20:00',
     NULL, 4, 4, 4),

    ('Cadastro duplicado',
     'Foram encontrados dois cadastros do mesmo cliente.',
     'Baixa', 'Aberto', '2026-08-24T14:10:00',
     NULL, 5, 3, 5),

    ('Redefinição de senha',
     'O usuário esqueceu sua senha de acesso.',
     'Baixa', 'Fechado', '2026-08-25T08:45:00',
     '2026-08-25T09:05:00', 2, 2, 1);

-- Interações dos chamados

INSERT INTO Interacoes
    (mensagem, data_interacao, autor, id_chamado)
VALUES
    ('Solicitado teste de recuperação de senha.',
     '2026-08-20T08:45:00', 'Camila Ferreira', 1),

    ('O problema continua após a redefinição.',
     '2026-08-20T09:10:00', 'Mariana Alves', 1),

    ('Será realizada uma análise do roteador.',
     '2026-08-21T09:40:00', 'André Martins', 2),

    ('Cache do sistema foi limpo e o relatório voltou a funcionar.',
     '2026-08-22T15:20:00', 'Camila Ferreira', 3),

    ('Fonte de alimentação encaminhada para substituição.',
     '2026-08-23T14:00:00', 'Beatriz Santos', 4),

    ('Senha redefinida e acesso confirmado pelo cliente.',
     '2026-08-25T09:00:00', 'Camila Ferreira', 6);