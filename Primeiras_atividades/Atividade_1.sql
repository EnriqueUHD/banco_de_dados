CREATE DATABASE db_RH;

USE db_RH;

CREATE TABLE tb_colaboradores(
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(80) NOT NULL,                            -- usei a limitação de documentação encontrado em passaporte
 cargo VARCHAR(60) NOT NULL,
 rg VARCHAR(9) NOT NULL,                               -- usei o varchar ao inves do int, para diminuir o risco de alteração
 data_admissao DATE,
 salario DECIMAL NOT NULL,
 check_in INT NOT NULL                                 -- registro da quantia de pontos batidos
);

SELECT * FROM tb_colaboradores;

INSERT INTO tb_colaboradores(nome,cargo,rg,data_admissao,salario,check_in) VALUES
("Geandro Araujo", "Tech Lead","212345678","2013-12-21", 20000.00, 323),
("Murilo Scapim", "Tech Lead","475613425","2015-12-21", 20000.00, 174),
("João Vitor de Oliveira", "Repositor","569875345","2005-08-21", 1900.00, 624),
("Adelbert Steiner", "Capitão da guarda","564789132","2000-10-11", 200000.00, 1023),
("Gabriel Costeira", "Atendente","698765432","2016-05-27", 1800.00, 123);

ALTER TABLE tb_colaboradores MODIFY salario DECIMAL(10,2);

SELECT * FROM tb_colaboradores WHERE salario > 2000;

SELECT * FROM tb_colaboradores WHERE salario < 2000;

UPDATE tb_colaboradores SET nome = "Geandro Araujo Alexandros XVII" WHERE id = 1;

-- apagando o banco de dados

SET SQL_SAFE_UPDATES = 0;

DROP DATABASE db_rh;

