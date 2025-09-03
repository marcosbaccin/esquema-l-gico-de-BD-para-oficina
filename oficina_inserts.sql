-- Clientes
INSERT INTO Cliente (nome, telefone, endereco) VALUES
('João Silva', '119999999', 'Rua A, 123'),
('Maria Souza', '119888888', 'Rua B, 456');

-- Veículos
INSERT INTO Veiculo (placa, modelo, ano, idCliente) VALUES
('ABC1234', 'Gol', 2015, 1),
('XYZ9876', 'Civic', 2020, 2);

-- Equipes
INSERT INTO Equipe (nomeEquipe) VALUES ('Equipe 1'), ('Equipe 2');

-- Mecânicos
INSERT INTO Mecanico (nome, endereco, especialidade, Equipe_idEquipe) VALUES
('Carlos Mec', 'Rua C, 10', 'Motor', 1),
('Ana Tec', 'Rua D, 20', 'Elétrica', 2);

-- Ordem de Serviço
INSERT INTO OrdemServico (dataEmissao, valorTotal, status, dataConclusao, idVeiculo, idEquipe) VALUES
(NOW(), 1200, 'Aberta', NULL, 1, 1),
(NOW(), 800, 'Concluída', NOW(), 2, 2);

-- Serviços
INSERT INTO Servico (descricao, valorReferencia) VALUES
('Troca de óleo', 100),
('Revisão elétrica', 200);

-- Serviços realizados em OS
INSERT INTO Servico_has_OrdemServico VALUES
(1, 1, 1, 100),
(2, 2, 1, 200);

-- Peças
INSERT INTO Peca (descricao, valorUnitario) VALUES
('Filtro de óleo', 50),
('Bateria 60Ah', 400);

-- Peças utilizadas em OS
INSERT INTO OrdemServico_has_Peca VALUES
(1, 1, 1, 50),
(2, 2, 1, 400);
