-- 1. Entidade base de eventos
CREATE TABLE Evento (
    idEvento INT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    dataInicio DATE NOT NULL,
    dataFim DATE NOT NULL,

    CONSTRAINT chk_evento_datas
        CHECK (dataFim >= dataInicio)
);

-- 2. Entidade base de empresas
CREATE TABLE Empresa (
    cnpj VARCHAR(18) PRIMARY KEY,
    nome VARCHAR(150) NOT NULL
);

-- 3. Especializacoes de Empresa
CREATE TABLE Organizadora (
    cnpj VARCHAR(18) PRIMARY KEY,

    CONSTRAINT fk_organizadora_empresa
        FOREIGN KEY (cnpj) REFERENCES Empresa(cnpj)
);

CREATE TABLE Promotora (
    cnpj VARCHAR(18) PRIMARY KEY,

    CONSTRAINT fk_promotora_empresa
        FOREIGN KEY (cnpj) REFERENCES Empresa(cnpj)
);

CREATE TABLE Patrocinadora (
    cnpj VARCHAR(18) PRIMARY KEY,

    CONSTRAINT fk_patrocinadora_empresa
        FOREIGN KEY (cnpj) REFERENCES Empresa(cnpj)
);

-- 4. Responsaveis por servico (uniao de Prestadora e Profissional)
CREATE TABLE ResponsavelServico (
    idResponsavel INT PRIMARY KEY
);

CREATE TABLE Prestadora (
    cnpj VARCHAR(18) PRIMARY KEY,
    idResponsavel INT UNIQUE,

    CONSTRAINT fk_prestadora_empresa
        FOREIGN KEY (cnpj) REFERENCES Empresa(cnpj),

    CONSTRAINT fk_prestadora_responsavel
        FOREIGN KEY (idResponsavel) REFERENCES ResponsavelServico(idResponsavel)
);

-- 5. Pessoas e especializacoes
CREATE TABLE Pessoa (
    cpf VARCHAR(14) PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    dataPagamento DATE,
    Associada VARCHAR(18),

    CONSTRAINT fk_pessoa_associada
        FOREIGN KEY (Associada) REFERENCES Empresa(cnpj)
);

CREATE TABLE Estudante (
    cpf VARCHAR(14) PRIMARY KEY,

    CONSTRAINT fk_estudante_pessoa
        FOREIGN KEY (cpf) REFERENCES Pessoa(cpf)
);

CREATE TABLE Profissional (
    cpf VARCHAR(14) PRIMARY KEY,
    idResponsavel INT UNIQUE,

    CONSTRAINT fk_profissional_pessoa
        FOREIGN KEY (cpf) REFERENCES Pessoa(cpf),

    CONSTRAINT fk_profissional_responsavel
        FOREIGN KEY (idResponsavel) REFERENCES ResponsavelServico(idResponsavel)
);

-- 6. Tarefas (com auto-relacionamento Compoe, evento Contem e responsavel Pessoa)
CREATE TABLE Tarefa (
    idTarefa INT PRIMARY KEY,
    descricao VARCHAR(255) NOT NULL,
    valorInscricao NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    Compoe INT,
    Contem INT NOT NULL,
    Responsavel VARCHAR(14) NOT NULL,

    CONSTRAINT fk_tarefa_compoe
        FOREIGN KEY (Compoe) REFERENCES Tarefa(idTarefa),

    CONSTRAINT fk_tarefa_contem
        FOREIGN KEY (Contem) REFERENCES Evento(idEvento),

    CONSTRAINT fk_tarefa_responsavel
        FOREIGN KEY (Responsavel) REFERENCES Pessoa(cpf)
);

-- 7. Inscricoes de pessoas em tarefas (N:M)
CREATE TABLE Inscrita (
    idTarefa INT NOT NULL,
    cpf VARCHAR(14) NOT NULL,

    PRIMARY KEY (idTarefa, cpf),

    CONSTRAINT fk_inscrita_tarefa
        FOREIGN KEY (idTarefa) REFERENCES Tarefa(idTarefa),

    CONSTRAINT fk_inscrita_pessoa
        FOREIGN KEY (cpf) REFERENCES Pessoa(cpf)
);

-- 8. Servicos (com responsavel de servico e evento Requer)
CREATE TABLE Servico (
    idServico INT PRIMARY KEY,
    descricao VARCHAR(255) NOT NULL,
    custo NUMERIC(10, 2) NOT NULL,
    estado VARCHAR(20) NOT NULL,
    Responsavel INT NOT NULL,
    Requer INT NOT NULL,

    CONSTRAINT chk_servico_estado
        CHECK (estado IN ('previsto', 'contratado', 'executado', 'pago')),

    CONSTRAINT fk_servico_responsavel
        FOREIGN KEY (Responsavel) REFERENCES ResponsavelServico(idResponsavel),

    CONSTRAINT fk_servico_requer
        FOREIGN KEY (Requer) REFERENCES Evento(idEvento)
);

-- 9. Relacionamentos N:M com Evento
CREATE TABLE Participa (
    cnpj VARCHAR(18) NOT NULL,
    idEvento INT NOT NULL,

    PRIMARY KEY (cnpj, idEvento),

    CONSTRAINT fk_participa_empresa
        FOREIGN KEY (cnpj) REFERENCES Empresa(cnpj),

    CONSTRAINT fk_participa_evento
        FOREIGN KEY (idEvento) REFERENCES Evento(idEvento)
);

CREATE TABLE Patrocina (
    idEvento INT NOT NULL,
    cnpj VARCHAR(18) NOT NULL,
    valor NUMERIC(12, 2) NOT NULL,
    estadoPatrocinio VARCHAR(20) NOT NULL,

    PRIMARY KEY (idEvento, cnpj),

    CONSTRAINT chk_patrocina_estado
        CHECK (estadoPatrocinio IN ('previsto', 'liberado')),

    CONSTRAINT fk_patrocina_evento
        FOREIGN KEY (idEvento) REFERENCES Evento(idEvento),

    CONSTRAINT fk_patrocina_patrocinadora
        FOREIGN KEY (cnpj) REFERENCES Patrocinadora(cnpj)
);
