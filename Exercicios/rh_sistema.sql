CREATE DATABASE db_empresa;

DROP DATABASE db_teste;

USE db_empresa;

CREATE TABLE tb_funcionarios(
	id bigint AUTO_INCREMENT,
    nome varchar(255) NOT NULL,
    cargo varchar(255) NOT NULL,
    data_admissao DATE,
    salario DECIMAL(10, 2),
    departamento varchar(100),
    PRIMARY KEY(id)
	
);

INSERT INTO tb_funcionarios(nome, cargo, data_admissao, salario, departamento) 
VALUES ("Bianca Caetano", "Desenvolvedora Fullstack", "2026-02-28", "3500.00", "Tecnologia da Informação");
	
INSERT INTO tb_funcionarios(nome, cargo, data_admissao, salario, departamento) 
VALUES ("Samuel Arruda", "Desenvolvedor Mobile", "2024-03-02", "2800.00", "Tecnologia da Informação"),
        ("Lívia Campos", "Analista de RH", "2018-10-10", "3500.00", "Recursos Humanos"),
        ("Mayara Ferreira", "Estagiária", "2020-08-18", "1400.00", "Financeiro"),
        ("Júlia Lima", "Psicóloga", "2022-02-28", "2500.00", "Psicologia");

SELECT * FROM tb_funcionarios;

SELECT * FROM tb_funcionarios WHERE salario > 2000.00; 

SELECT * FROM tb_funcionarios WHERE salario < 2000.00;

SELECT nome,
		DATE_FORMAT(data_admissao, '%d/%m/%Y') AS Data_Admissao,
        CONCAT('R$', FORMAT(salario, 2, 'pt-BR')) AS Salario_Formatado
FROM tb_funcionarios;

UPDATE tb_funcionarios SET salario = 3500.00, cargo = "Desenvolvedor Mobile" WHERE id = 2;

SELECT * FROM tb_funcionarios WHERE id = 2;