CREATE DATABASE ecommerce_sistema;

USE ecommerce_sistema;

SET SQL_SAFE_UPDATES = 1;

CREATE TABLE tb_produtos(
    id bigint AUTO_INCREMENT,
    nome varchar(255) NOT NULL,
    categoria VARCHAR(100),
    marca VARCHAR (100),
    preco decimal (10, 2),
    estoque INT,
    PRIMARY KEY (id)
);

INSERT INTO tb_produtos(nome, categoria, marca, preco, estoque)
VALUES 
	("Smartphone G15", "Eletrônicos", "TechPlus", 2500.00, 50),
	("Mouse Gamer", "Periféricos", "LogiMax", 150.00, 120),
	("Monitor 24 Polegadas", "Hardware", "Vision", 890.00, 30),
	("Fone de Ouvido BT", "Acessórios", "SoundWay", 199.90, 200),
	("Teclado Mecânico", "Periféricos", "KeyMaster", 450.00, 45),
	("Cadeira Office", "Móveis", "Comfort", 1200.00, 15),
	("Pendrive 64GB", "Armazenamento", "DataStore", 45.00, 500),
	("Notebook Pro", "Eletrônicos", "TechPlus", 5400.00, 10);

SELECT * FROM tb_produtos;

SELECT * FROM tb_produtos WHERE preco > 500.00;

SELECT * FROM tb_produtos WHERE preco < 500.00;

UPDATE tb_produtos SET preco = 399.00, estoque = 60 WHERE id = 5;

SELECT nome, 
       CONCAT('R$ ', FORMAT(preco, 2, 'pt_BR')) AS Preco_Formatado 
FROM tb_produtos;