CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
descricao VARCHAR(255) NOT NULL,
tipo VARCHAR(255)
);

CREATE TABLE tb_produtos(
id BIGINT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
quantidade INT,
preco DECIMAL(6,2) NOT NULL,
marca VARCHAR(255)
);

SELECT * FROM tb_produtos;

ALTER TABLE tb_produtos ADD categoria_id BIGINT;

ALTER TABLE tb_produtos ADD CONSTRAINT fk_produtos_categorias 
FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id);

INSERT INTO tb_categorias
(descricao, tipo) VALUES
("itens usados para proteger, perfumar e embelezar o corpo", "Cosmetico"),
("itens usados para limpar, proteger e manter a saúde do corpo e do ambiente", "Higiênico"),
("itens com finalidade de diagnosticar, prevenir, curar ou aliviar doenças e seus sintomas", "Medicamento");

INSERT INTO tb_produtos(nome, quantidade, preco, marca, categoria_id) VALUES
("Delineador", 50, 12.00,"Vult", 1),   
("Absorvente", 50, 10.99, "Intimus", 2), 
("Desodorante", 50, 12.00, "Rexona", 2), 
("Shampoo", 100, 18.00, "Elseve", 2),
("Pasta de dentes", 40, 8.21, "Colgate", 2), 
("Paracetamol", 200, 42.00, "Tylenol", 3), 
("Antialérgico pediátrico", 30, 38.00, "Allegra", 3), 
("Blush", 50, 54.00, "Vult", 1); 


SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco > 5.00 AND preco < 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";

SELECT nome, quantidade, preco, marca, descricao, tipo FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT nome, quantidade, preco, marca, descricao, tipo FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tipo LIKE "Cosmetico";

-- apagando o banco de dados

SET SQL_SAFE_UPDATES = 0;

DROP DATABASE db_farmacia_bem_estar;