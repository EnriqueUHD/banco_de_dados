CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE tb_alunos(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
nota_1 DECIMAL(5,2),
nota_2 DECIMAL(5,2),
presenca INT,
trabalhos INT
);

INSERT INTO tb_alunos(nome, nota_1, nota_2, presenca, trabalhos) 
VALUES
("Maria Luisa", 7.5, 5.4, 20, 3),
("Maria Fernanda", 10.0, 10.0, 25, 3),
("Fernanda", 6.0, 8.2, 29, 3),
("João", 9.1, 6.3, 27, 3),
("Mario", 8.2, 6.4, 30, 3),
("Leonardo", 10.0, 3.4, 12, 3),
("Luisa", 7.9, 7.4, 21, 3),
("Igor", 4.7, 9.6, 26, 3);

SELECT * FROM tb_alunos;

ALTER TABLE tb_alunos
ADD COLUMN media DECIMAL(5,2) 
GENERATED ALWAYS AS ((nota_1 + nota_2) / 2) STORED;

SELECT * FROM tb_alunos WHERE media > 7;

SELECT * FROM tb_alunos WHERE media < 7;

UPDATE tb_alunos SET nota_1 = 9.00 WHERE id = 5;

-- apagando o banco de dados

SET SQL_SAFE_UPDATES = 0;

DROP DATABASE db_escola;
