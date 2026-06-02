DROP DATABASE IF EXISTS loja;
CREATE DATABASE IF NOT EXISTS loja;
USE loja;

CREATE TABLE produtos (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nome VARCHAR(255),
 quantidade INT,
 valor DECIMAL(10,2),
 categoria VARCHAR(255)
 );
 
 CREATE TABLE movimentacoes (
 id INT AUTO_INCREMENT PRIMARY KEY,
 dt_entrada DATE,
 dt_saida DATE,
 tipo VARCHAR(255),
 quantidade_chegou INT,
 id_produto INT
 );
 
 CREATE VIEW vw_produtos AS
SELECT
 nome,
 quantidade,
 valor,
 categoria,
 (quantidade * valor) AS valor_total
FROM produtos;
 
