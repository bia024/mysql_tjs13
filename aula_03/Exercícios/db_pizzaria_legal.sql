DROP DATABASE db_pizzaria_legal;

CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
    id bigint AUTO_INCREMENT,
    descricao varchar(255) NOT NULL,
    tamanho varchar(255),
    PRIMARY KEY (id)
);

INSERT INTO tb_categorias (descricao, tamanho)
VALUES ("Salgada", "Grande");

INSERT INTO tb_categorias (descricao, tamanho)
VALUES ("Doce", "Broto");

INSERT INTO tb_categorias (descricao, tamanho)
VALUES ("Vegetariana", "Grande");

INSERT INTO tb_categorias (descricao, tamanho)
VALUES ("Especial", "Gigante");

INSERT INTO tb_categorias (descricao, tamanho)
VALUES ("Vegana", "Média");

SELECT * FROM tb_categorias;

CREATE TABLE tb_pizzas(
    id bigint AUTO_INCREMENT,
    nome varchar(255) NOT NULL,
    ingredientes varchar(255),
    borda_recheada boolean,
    preco decimal(6, 2),
    categoria_id bigint,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Mussarela", "Queijo mussarela e orégano", false, 40.00, 1);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Calabresa", "Calabresa e cebola", true, 48.00, 1);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Brigadeiro", "Chocolate e granulado", false, 35.00, 2);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Marguerita", "Manjericão e queijo", true, 55.00, 3);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Quatro Queijos", "Mussarela, provolone, parmesão e gorgonzola", true, 65.00, 1);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Romeu e Julieta", "Goiabada e queijo", false, 52.00, 2);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Shimeji Especial", "Shimeji e queijo vegano", false, 85.00, 5);

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id)
VALUES ("Frango com Catupiry", "Frango desfiado e catupiry", true, 47.00, 1);

SELECT * FROM tb_pizzas;

SELECT * FROM tb_pizzas WHERE preco > 45.00;

SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE "%M%";

SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.descricao = "Doce";tb_pizzastb_categorias