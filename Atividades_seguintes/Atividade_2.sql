CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
id_categorias BIGINT AUTO_INCREMENT PRIMARY KEY,
descricao VARCHAR(255) NOT NULL,
tipo VARCHAR(255) 
);

-- CREATE TABLE tb_pedidos( 
-- id_pedidos BIGINT AUTO_INCREMENT PRIMARY KEY,      caso fosse implementar os pedidos aqui, teria que mudar a relação das tabelas
-- sabor_1 DECIMAL(5,2) NOT NULL,                     dai pro calculo, os sabores teriam uma base menor ou mudando a equação
-- sabor_2 DECIMAL(5,2),                              exemplo de base, calabresa 2.70 * 30 =  81
-- sabor_3 DECIMAL(5,2),
-- sabor_4 DECIMAL(5,2),
-- );
-- ALTER TABLE tb_pedidos
-- ADD COLUMN total DECIMAL(6,2)
-- GENERATED ALWAYS AS (((sabor_1 + sabor_2 + sabor_3 + sabor_4) / 4) * tamanho) STORED;

CREATE TABLE tb_pizzas(
id_pizzas BIGINT AUTO_INCREMENT PRIMARY KEY,
sabores VARCHAR(255) NOT NULL,
sabor_valor DECIMAL(6,2),
tamanho INT,
adicionais VARCHAR(255)           -- cobrados separadamente
);

SELECT * FROM tb_pizzas;

ALTER TABLE tb_pizzas ADD categoria_id BIGINT;

ALTER TABLE tb_pizzas ADD CONSTRAINT fk_pizzas_categorias
FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id_categorias);

INSERT INTO tb_categorias(descricao, tipo) 
VALUES
("Calabresa, molho de tomate, queijo mussarela, massa tradicional","Salgada"),
("Bacon, molho de tomate, queijo mussarela, massa tradicional","Salgada"),
("Bacon, cheddar, molho de tomate, queijo mussarela, massa tradicional","Salgada"),
("Pepperoni, molho de tomate, queijo mussarela, massa tradicional","Salgada"),
("Frango, catupiry, molho de tomate, queijo mussarela, massa tradicional","Salgada"),
("Chocolate preto, queijo mussarela, massa tradicional","Doce"),
("Chocolate branco, queijo mussarela, massa tradicional","Doce"),
("Chocolate branco, chocolate preto, queijo mussarela, massa tradicional","Doce");

INSERT INTO tb_pizzas(sabores, sabor_valor, tamanho, adicionais, categoria_id) VALUES
("Calabresa", 65.50, 30, "com borda recheada", 1),
("Bacon", 70.80, 30, "com borda recheada", 2),
("Bacon com cheddar", 85.00, 35, "sem borda", 3),
("Pepperoni", 77.80, 30, "com borda recheada", 4),
("Frango com catupiry", 62.5, 25,"sem borda", 5),
("Chocolate preto", 40.5, 20, "sem borda", 6),
("Chocolate branco", 57.5, 25, "sem borda", 7),
("Mista de chocolate", 40.5, 20, "sem borda", 8);

SELECT * FROM tb_pizzas WHERE sabor_valor > 45.00;

SELECT * FROM tb_pizzas WHERE sabor_valor > 50.00 AND sabor_valor < 100.00;

SELECT * FROM tb_pizzas WHERE sabores LIKE "%M%";

SELECT sabores, sabor_valor, tamanho, adicionais, descricao, tipo FROM tb_pizzas
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id_categorias;

SELECT sabores, sabor_valor, tamanho, adicionais, descricao, tipo FROM tb_pizzas
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id_categorias
WHERE tipo LIKE "Doce";

-- apagando o banco de dados

SET SQL_SAFE_UPDATES = 0;

DROP DATABASE db_pizzaria_legal;