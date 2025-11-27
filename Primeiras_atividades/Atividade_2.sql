CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos(
id BIGINT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
quantidade INT,
preco DECIMAL(8,2) NOT NULL,
marca VARCHAR(255)
);

INSERT INTO tb_produtos(nome, quantidade, preco, marca) VALUES 
("HeadSet Gamer", 100, 250.00, "Acer"),
("Microfone Gamer", 100, 120.00, "SuperFrame"),
("Cartão de memória 512GB", 10, 350.00, "Kingston"),
("Monitor Gamer 27 Pol", 100, 899.00, "SuperFrame"),
("SSD NVMe 7400MBs", 100, 619.00, "GAMMMIX"),
("Gabinete Gamer mini Tower", 100, 300.00, "Acer"),
("Notebook", 100, 2300.00, "Dell"),
("Processador AMD Ryzen 7 5700G", 100, 1000.00, "AMD"),
("Processador Intel Core i7", 100, 2100.00, "Intel"),
("Fonte 650W", 100, 450.00, "Gigabyte");

SELECT * FROM tb_produtos;

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
descricao VARCHAR(255) NOT NULL
);

SELECT * FROM tb_categorias;

INSERT INTO tb_categorias
(descricao) VALUE 
("Hardware"),
("Periféricos"),
("Monitores"),
("Gabinetes"),
("Notebooks");

ALTER TABLE tb_produtos ADD categoriaid BIGINT;

ALTER TABLE tb_produtos ADD CONSTRAINT fk_produtos_categorias 
FOREIGN KEY (categoriaid) REFERENCES tb_categorias(id);

SELECT * FROM tb_produtos;

UPDATE tb_produtos SET categoriaid = 2 WHERE id = 1;
UPDATE tb_produtos SET categoriaid = 2 WHERE id = 2;
UPDATE tb_produtos SET categoriaid = 2 WHERE id = 3;
UPDATE tb_produtos SET categoriaid = 3 WHERE id = 4;
UPDATE tb_produtos SET categoriaid = 1 WHERE id = 5;
UPDATE tb_produtos SET categoriaid = 4 WHERE id = 6;
UPDATE tb_produtos SET categoriaid = 5 WHERE id = 7;
UPDATE tb_produtos SET categoriaid = 1 WHERE id = 8;
UPDATE tb_produtos SET categoriaid = 1 WHERE id = 9;
UPDATE tb_produtos SET categoriaid = 1 WHERE id = 10;

SELECT * FROM tb_produtos WHERE preco > 500;

SELECT * FROM tb_produtos WHERE preco < 500;

INSERT INTO tb_produtos
(nome, quantidade, preco, marca) VALUES
("Placa de video RX 580", 10, 800.00, "AMD", 1),
("GeForce RTX 3060", 10, 1800.00, "NVIDIA", 1);

SELECT nome, quantidade, preco, marca, descricao FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id;

-- apagando o banco de dados

SET SQL_SAFE_UPDATES = 0;

DROP DATABASE db_ecommerce;
