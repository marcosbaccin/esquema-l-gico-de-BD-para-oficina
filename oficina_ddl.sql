CREATE DATABASE Oficina;
USE Oficina;

-- Cliente
CREATE TABLE Cliente (
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    telefone VARCHAR(45),
    endereco VARCHAR(45)
);

-- Veículo
CREATE TABLE Veiculo (
    idVeiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa VARCHAR(45) NOT NULL UNIQUE,
    modelo VARCHAR(45),
    ano INT,
    idCliente INT,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Equipe
CREATE TABLE Equipe (
    idEquipe INT PRIMARY KEY AUTO_INCREMENT,
    nomeEquipe VARCHAR(45)
);

-- Mecânico
CREATE TABLE Mecanico (
    idMecanico INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    endereco VARCHAR(45),
    especialidade VARCHAR(45),
    Equipe_idEquipe INT,
    FOREIGN KEY (Equipe_idEquipe) REFERENCES Equipe(idEquipe)
);

-- Ordem de Serviço
CREATE TABLE OrdemServico (
    idOS INT PRIMARY KEY AUTO_INCREMENT,
    dataEmissao DATETIME NOT NULL,
    valorTotal FLOAT,
    status VARCHAR(45),
    dataConclusao DATETIME,
    idVeiculo INT,
    idEquipe INT,
    FOREIGN KEY (idVeiculo) REFERENCES Veiculo(idVeiculo),
    FOREIGN KEY (idEquipe) REFERENCES Equipe(idEquipe)
);

-- Serviço
CREATE TABLE Servico (
    idServico INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(45),
    valorReferencia FLOAT
);

-- Associação Serviço x Ordem de Serviço
CREATE TABLE Servico_has_OrdemServico (
    Servico_idServico INT,
    OrdemServico_idOS INT,
    quantidade INT,
    valorUnitario FLOAT,
    PRIMARY KEY (Servico_idServico, OrdemServico_idOS),
    FOREIGN KEY (Servico_idServico) REFERENCES Servico(idServico),
    FOREIGN KEY (OrdemServico_idOS) REFERENCES OrdemServico(idOS)
);

-- Peça
CREATE TABLE Peca (
    idPeca INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(45),
    valorUnitario FLOAT
);

-- Associação Ordem de Serviço x Peça
CREATE TABLE OrdemServico_has_Peca (
    OrdemServico_idOS INT,
    Peca_idPeca INT,
    quantidade INT,
    valorUnitario FLOAT,
    PRIMARY KEY (OrdemServico_idOS, Peca_idPeca),
    FOREIGN KEY (OrdemServico_idOS) REFERENCES OrdemServico(idOS),
    FOREIGN KEY (Peca_idPeca) REFERENCES Peca(idPeca)
);
