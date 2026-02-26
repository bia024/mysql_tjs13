DROP DATABASE db_generation_game_online;

CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
    id bigint AUTO_INCREMENT,
    nome_classe varchar(255) NOT NULL,
    habilidade varchar(255),
    PRIMARY KEY (id)
);

INSERT INTO tb_classes (nome_classe, habilidade)
VALUES ("Guerreiro", "Escudo Supremo");

INSERT INTO tb_classes (nome_classe, habilidade)
VALUES ("Mago", "Bola de Fogo");

INSERT INTO tb_classes (nome_classe, habilidade)
VALUES ("Arqueiro", "Flecha de Gelo");

INSERT INTO tb_classes (nome_classe, habilidade)
VALUES ("Assassino", "Invisibilidade");

INSERT INTO tb_classes (nome_classe, habilidade)
VALUES ("Curandeiro", "Ressurreição");

SELECT * FROM tb_classes;

CREATE TABLE tb_personagens(
    id bigint AUTO_INCREMENT,
    nome varchar(255) NOT NULL,
    nivel int,
    ataque int,
    defesa int,
    classe_id bigint,
    PRIMARY KEY (id),
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Artur", 50, 2500, 1500, 1);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Morgana", 52, 3000, 1200, 2);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Robin", 45, 1800, 900, 3);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Sombra", 48, 2200, 800, 4);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Luzia", 60, 1200, 2500, 5);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Aragorn", 55, 2800, 2000, 1);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Circe", 42, 2100, 1100, 2);

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id)
VALUES ("Legolas", 38, 1900, 1050, 3);

SELECT * FROM tb_personagens;

SELECT * FROM tb_personagens WHERE ataque > 2000;

SELECT * FROM tb_personagens WHERE defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%C%";

SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome_classe = "Arqueiro";