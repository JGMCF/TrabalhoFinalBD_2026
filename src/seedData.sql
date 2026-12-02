-- 1. Eventos (5 registros)
INSERT INTO Evento (idEvento, nome, dataInicio, dataFim) VALUES
    (1, 'Congresso de Tecnologia 2027', '2027-05-10', '2027-05-12'),
    (2, 'Hackathon Inovacao Urbana', '2027-06-04', '2027-06-06'),
    (3, 'Simposio de Dados e IA', '2027-07-15', '2027-07-16'),
    (4, 'Expo Startups Sudeste', '2027-08-20', '2027-08-22'),
    (5, 'Forum de Engenharia e Software', '2027-09-09', '2027-09-10');

-- 2. Empresas (15 registros para garantir 5 em cada especializacao)
INSERT INTO Empresa (cnpj, nome) VALUES
    ('10.000.001/0001-01', 'Apex Eventos Ltda'),
    ('10.000.002/0001-02', 'Horizonte Organizacao ME'),
    ('10.000.003/0001-03', 'Vanguarda Planejamento SA'),
    ('10.000.004/0001-04', 'Summit Gestao de Eventos'),
    ('10.000.005/0001-05', 'Conecta Cerimonial Ltda'),
    ('20.000.001/0001-06', 'MidiaPulse Promocoes'),
    ('20.000.002/0001-07', 'Bumerangue Comunicacao'),
    ('20.000.003/0001-08', 'Estrela Divulgacao SA'),
    ('20.000.004/0001-09', 'Impulso Marketing Ltda'),
    ('20.000.005/0001-10', 'Foco Publicidade ME'),
    ('30.000.001/0001-11', 'NovaEra Capital SA'),
    ('30.000.002/0001-12', 'Banco Delta Institucional'),
    ('30.000.003/0001-13', 'Solucao Cloud Brasil'),
    ('30.000.004/0001-14', 'Energia Verde Holding'),
    ('30.000.005/0001-15', 'Grupo Horizonte Investimentos'),
    ('40.000.001/0001-16', 'SomLuz Estruturas e Audio'),
    ('40.000.002/0001-17', 'SeguraMax Vigilancia Ltda'),
    ('40.000.003/0001-18', 'Sabor & Cia Buffet'),
    ('40.000.004/0001-19', 'RedeFibra Telecom'),
    ('40.000.005/0001-20', 'LimpaFacil Servicos Gerais');

-- 3. Especializacoes de Empresa (5 cada)
INSERT INTO Organizadora (cnpj) VALUES
    ('10.000.001/0001-01'),
    ('10.000.002/0001-02'),
    ('10.000.003/0001-03'),
    ('10.000.004/0001-04'),
    ('10.000.005/0001-05');

INSERT INTO Promotora (cnpj) VALUES
    ('20.000.001/0001-06'),
    ('20.000.002/0001-07'),
    ('20.000.003/0001-08'),
    ('20.000.004/0001-09'),
    ('20.000.005/0001-10');

INSERT INTO Patrocinadora (cnpj) VALUES
    ('30.000.001/0001-11'),
    ('30.000.002/0001-12'),
    ('30.000.003/0001-13'),
    ('30.000.004/0001-14'),
    ('30.000.005/0001-15');

-- 4. Responsaveis por servico (10 registros: 5 para Prestadora e 5 para Profissional)
INSERT INTO ResponsavelServico (idResponsavel) VALUES
    (1), (2), (3), (4), (5),
    (6), (7), (8), (9), (10);

INSERT INTO Prestadora (cnpj, idResponsavel) VALUES
    ('40.000.001/0001-16', 1),
    ('40.000.002/0001-17', 2),
    ('40.000.003/0001-18', 3),
    ('40.000.004/0001-19', 4),
    ('40.000.005/0001-20', 5);

-- 5. Pessoas (10 registros: 5 Estudante e 5 Profissional)
INSERT INTO Pessoa (cpf, nome, dataPagamento, Associada) VALUES
    ('111.111.111-01', 'Lucas Almeida', '2027-04-10', '30.000.003/0001-13'),
    ('111.111.111-02', 'Mariana Costa', '2027-04-12', NULL),
    ('111.111.111-03', 'Rafael Mendes', NULL, '10.000.001/0001-01'),
    ('111.111.111-04', 'Beatriz Rocha', '2027-04-18', NULL),
    ('111.111.111-05', 'Gabriel Souza', '2027-04-20', '20.000.001/0001-06'),
    ('222.222.222-06', 'Camila Ferreira', '2027-04-05', '30.000.001/0001-11'),
    ('222.222.222-07', 'Eduardo Lima', '2027-04-08', '40.000.004/0001-19'),
    ('222.222.222-08', 'Fernanda Dias', '2027-04-11', NULL),
    ('222.222.222-09', 'Thiago Martins', '2027-04-14', '10.000.002/0001-02'),
    ('222.222.222-10', 'Patricia Neves', '2027-04-15', '30.000.004/0001-14');

INSERT INTO Estudante (cpf) VALUES
    ('111.111.111-01'),
    ('111.111.111-02'),
    ('111.111.111-03'),
    ('111.111.111-04'),
    ('111.111.111-05');

INSERT INTO Profissional (cpf, idResponsavel) VALUES
    ('222.222.222-06', 6),
    ('222.222.222-07', 7),
    ('222.222.222-08', 8),
    ('222.222.222-09', 9),
    ('222.222.222-10', 10);

-- 6. Tarefas (6 registros, incluindo subtarefas via Compoe)
INSERT INTO Tarefa (idTarefa, descricao, valorInscricao, Compoe, Contem, Responsavel) VALUES
    (1, 'Montagem do auditorio principal', 0.00, NULL, 1, '222.222.222-06'),
    (2, 'Teste de som e projecao', 0.00, 1, 1, '222.222.222-07'),
    (3, 'Credenciamento de participantes', 25.00, NULL, 2, '222.222.222-08'),
    (4, 'Painel de arquitetura de dados', 50.00, NULL, 3, '222.222.222-09'),
    (5, 'Rodada de pitches com investidores', 80.00, NULL, 4, '222.222.222-10'),
    (6, 'Curadoria de artigos tecnicos', 40.00, NULL, 5, '222.222.222-06');

-- 7. Inscricoes em tarefas (6 registros)
INSERT INTO Inscrita (idTarefa, cpf) VALUES
    (3, '111.111.111-01'),
    (4, '111.111.111-01'),
    (3, '111.111.111-02'),
    (4, '111.111.111-03'),
    (5, '111.111.111-04'),
    (6, '111.111.111-05');

-- 8. Servicos (5 registros)
INSERT INTO Servico (idServico, descricao, custo, estado, Responsavel, Requer) VALUES
    (1, 'Locacao de sistema de som', 4500.00, 'pago', 1, 1),
    (2, 'Equipe de seguranca no local', 3200.00, 'executado', 2, 2),
    (3, 'Coffee break e alimentacao', 6800.00, 'contratado', 3, 3),
    (4, 'Link de internet dedicado', 2100.00, 'previsto', 4, 4),
    (5, 'Consultoria de palestra tecnica', 3500.00, 'contratado', 6, 5);

-- 9. Participa e Patrocina (N:M com Evento)
INSERT INTO Participa (cnpj, idEvento) VALUES
    ('10.000.001/0001-01', 1),
    ('20.000.001/0001-06', 1),
    ('30.000.001/0001-11', 1),
    ('30.000.001/0001-11', 2),
    ('30.000.002/0001-12', 3),
    ('30.000.003/0001-13', 4);

INSERT INTO Patrocina (idEvento, cnpj, valor, estadoPatrocinio) VALUES
    (1, '30.000.001/0001-11', 25000.00, 'liberado'),
    (2, '30.000.001/0001-11', 15000.00, 'previsto'),
    (3, '30.000.002/0001-12', 30000.00, 'liberado'),
    (4, '30.000.003/0001-13', 20000.00, 'previsto'),
    (5, '30.000.004/0001-14', 18000.00, 'liberado');