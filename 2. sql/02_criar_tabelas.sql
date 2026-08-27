USE BancoEmprestimos;
GO

CREATE TABLE Clientes (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    empresa VARCHAR(100)
);

CREATE TABLE Tecnicos (
    id_tecnico INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    especialidade VARCHAR(50),
    ativo BIT NOT NULL DEFAULT 1
);

CREATE TABLE Categorias (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(150)
);

CREATE TABLE Chamados (
    id_chamado INT IDENTITY(1,1) PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descricao VARCHAR(500) NOT NULL,
    prioridade VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Aberto',
    data_abertura DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    data_fechamento DATETIME2 NULL,
    id_cliente INT NOT NULL,
    id_tecnico INT NULL,
    id_categoria INT NOT NULL,

    CONSTRAINT FK_Chamados_Clientes
        FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),

    CONSTRAINT FK_Chamados_Tecnicos
        FOREIGN KEY (id_tecnico) REFERENCES Tecnicos(id_tecnico),

    CONSTRAINT FK_Chamados_Categorias
        FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria),

    CONSTRAINT CK_Chamados_Prioridade
        CHECK (prioridade IN ('Baixa', 'Media', 'Alta')),

    CONSTRAINT CK_Chamados_Status
        CHECK (status IN ('Aberto', 'Em andamento', 'Fechado'))
);

CREATE TABLE Interacoes (
    id_interacao INT IDENTITY(1,1) PRIMARY KEY,
    mensagem VARCHAR(500) NOT NULL,
    data_interacao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    autor VARCHAR(100) NOT NULL,
    id_chamado INT NOT NULL,

    CONSTRAINT FK_Interacoes_Chamados
        FOREIGN KEY (id_chamado) REFERENCES Chamados(id_chamado)
);