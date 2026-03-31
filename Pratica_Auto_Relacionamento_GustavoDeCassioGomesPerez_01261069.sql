CREATE DATABASE sprint2;
use sprint2;

CREATE TABLE AreaEmpresa(
	idArea INT PRIMARY KEY AUTO_INCREMENT,
    nomeArea VARCHAR(45),
    sigla CHAR(3) -- mkt -> marketing
);

INSERT INTO AreaEmpresa (nomeArea, sigla) VALUES
('Tecnologia da Informação e Comunicação', 'TIC'),
('Recursos Humanos', 'RH'),
('Marketing', 'MKT'),
('Financeiro', 'FIN'),
('Vendas', 'VEN');

CREATE TABLE Funcionario(
	idFuncionario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    cpf CHAR(14),
    dataNascimento DATE,
    salario DOUBLE(7,2),
	fkSuperior INT,
    CONSTRAINT chFkSuperior FOREIGN KEY (fkSuperior) REFERENCES Funcionario(idFuncionario),
    fkArea INT,
    CONSTRAINT chFkArea FOREIGN KEY (fkArea) REFERENCES AreaEmpresa(idArea)
);

INSERT INTO Funcionario (nome, cpf, dataNascimento, salario, fkSuperior, fkArea) VALUES
('Gustavo', '111.222.333-44', '2004-11-26', 25000.00, NULL, 1),
('deCassio', '111.222.333-55', '2005-12-31', 7000.00, 1, 1),
('Gomes', '111.222.333-66', '2008-03-03', 7500.00, 1, 1),
('GustavoPerez', '222.333.444-77', '2000-01-15', 27000.00, null, 3),
('Perez', '222.333.444-88', '2008-03-03', 3500.00, 4, 3),
('GustavoGomes', '333.444.555-99', '2008-03-03', 17500.00, null, 2),
('GustavoDeCassio', '333.444.555-00', '2008-03-03', 5500.00, null, 4),
('Getulio', '333.444.555-98', '2008-03-03', 50000.00, null, 5),
('Julia', '333.444.555-52', '2009-05-23', 5500.00, 6, 2);

TRUNCATE Funcionario;