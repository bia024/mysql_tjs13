CREATE DATABASE db_escola_registro;

USE db_escola_registro;

CREATE TABLE tb_estudantes(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    data_nascimento DATE,
    turma VARCHAR(50),
    nota DECIMAL(3, 1),
    endereco VARCHAR(255),
    PRIMARY KEY (id)
);

INSERT INTO tb_estudantes (nome, data_nascimento, turma, nota, endereco) 
VALUES 
("Beatriz Siqueira", "2010-09-10", "8º Ano A", 8.5, "Rua das Flores, 123"),
("Marcos Vinícius", "2011-05-20", "7º Ano B", 6.0, "Av. Central, 456"),
("Ana Clara", "2010-09-30", "8º Ano A", 9.2, "Rua dos Pinheiros, 78"),
("Gabriel Santos", "2009-08-12", "9º Ano C", 5.5, "Rua Ipê, 10"),
("Manoela Maria", "2011-06-09", "7º Ano B", 7.8, "Rua das Palmeiras, 202"),
("Pedro Henrique", "2010-04-04", "8º Ano A", 4.5, "Av. Brasil, 999"),
("Mariana Souza", "2009-12-25", "9º Ano C", 10.0, "Rua da Paz, 55"),
("Igor Alencar", "2011-06-18", "7º Ano B", 6.8, "Rua 15 de Novembro, 30");

SELECT * FROM tb_estudantes;

SELECT * FROM tb_estudantes WHERE nota > 7.0;

SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes SET nota = 7.5 WHERE id = 6;

SELECT nome, turma, nota FROM tb_estudantes;

SET SQL_SAFE_UPDATES = 1;

SELECT nome,
       DATE_FORMAT(data_nascimento, '%d/%m/%Y') AS Data_Nascimento
	-- nota
FROM tb_estudantes;