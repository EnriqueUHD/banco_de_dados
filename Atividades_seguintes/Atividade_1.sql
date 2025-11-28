CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
id_classes BIGINT AUTO_INCREMENT PRIMARY KEY,
jobs VARCHAR(255) NOT NULL,
weapons VARCHAR(255) NOT NULL,
skills VARCHAR(255) NOT NULL
);

CREATE TABLE tb_status(
id_status BIGINT AUTO_INCREMENT PRIMARY KEY,
forca INT,
inteligencia INT,
sabedoria INT,
dextreza INT,
constituicao INT
);

CREATE TABLE tb_personagens(
id_personagem BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
idade INT,
nivel INT,
tendencia VARCHAR(255),
poder_ataque INT,
poder_defesa INT
);

ALTER TABLE tb_personagens ADD classes_id BIGINT;

ALTER TABLE tb_personagens ADD CONSTRAINT fk_personagens_classes 
FOREIGN KEY (classes_id) REFERENCES tb_classes(id_classes);

ALTER TABLE tb_personagens ADD status_id BIGINT;

ALTER TABLE tb_personagens ADD CONSTRAINT fk_personagens_status 
FOREIGN KEY (status_id) REFERENCES tb_status(id_status);

SELECT * FROM tb_personagens;

INSERT INTO tb_classes(jobs, weapons, skills) 
VALUES
("Warrior/Guerreiro", "Espada longa 1h/2h", "Giro Brutal"),
("Thief/Ladrão", "Espada curta/adaga", "Roubar"),
("Mage/Mago", "Cajadao/grimório", "Bola de fogo"),
("Bard/Bardo", "Rapieira", "Canção do sono"),
("Barbarian/Barbaro", "Machado de Guerra", "Furia"),
("Paladin/Paladino", "Espada longa e escudo", "Golpe divino"),
("Cleric/Clérigo", "Foco divino", "Benção da Cura");

INSERT INTO tb_status(forca, inteligencia, sabedoria, dextreza, constituicao)
VALUES
(14, 8, 10, 12, 15),
(10, 12, 14, 15, 8),       
(8, 15, 14, 12, 10),
(10, 12, 15, 14, 8),
(15, 8, 10, 14, 12),
(12, 8, 15, 10, 14),
(8, 10, 15, 12, 14);

INSERT INTO tb_personagens(nome, idade, nivel, tendencia, poder_ataque, poder_defesa,
 classes_id, status_id)
VALUES
("Daniel", 25, 1, "Leal Bom", 3000, 1000, 3, 3),
("Fernanda", 19, 1, "Leal Bom", 1000, 3000, 7, 7),
("Enrique", 27, 1, "Caótico neutro", 2500, 1500, 2, 2),
("Geandro", 25, 1, "Neutro Bom", 1800, 2500, 6, 6),
("Murilo", 25, 1, "Neutro Bom", 1800, 2500, 6, 6),
("Jeferson", 24, 1, "Neutro", 2100, 2100, 1, 1),
("Kali", 26, 1, "Leal neutro", 1500, 1500, 4, 4),
("Lia", 24, 1, "Leal neutro", 3000, 1000, 3, 3);

SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa > 1000 AND poder_defesa < 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%c%";

SELECT nome, idade, nivel, tendencia, poder_ataque, poder_defesa, jobs, weapons, skills FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.classes_id = tb_classes.id_classes;

SELECT nome, idade, nivel, tendencia, poder_ataque, poder_defesa, jobs, weapons, skills, forca, inteligencia, sabedoria,
dextreza, constituicao FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.classes_id = tb_classes.id_classes
INNER JOIN tb_status ON tb_personagens.status_id = tb_status.id_status;

SELECT nome, idade, nivel, tendencia, poder_ataque, poder_defesa, jobs, weapons, skills FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.classes_id = tb_classes.id_classes
WHERE jobs like "%Paladino%";

-- apagando o banco de dados

SET SQL_SAFE_UPDATES = 0;

DROP DATABASE db_generation_game_online;