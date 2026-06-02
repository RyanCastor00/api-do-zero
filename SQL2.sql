INSERT INTO produtos (nome, quantidade, valor, categoria)
VALUES
('Arroz', 2, 20.00, 'Alimento'),
('Mouse', 3, 50.00, 'Informática'),
('Caderno', 5, 15.00, 'Papelaria');

INSERT INTO movimentacoes (dt_entrada, dt_saida, tipo, quantidade_chegou)
VALUES
('2025-09-01', '2025-10-01', 'Alimento', 30),
('2025-09-02', '2025-10-01', 'Informática', 20),
('2025-09-03', '2025-10-01', 'Papelaria', 50);

SELECT
 categoria,
 SUM(quantidade * valor) AS valor_total
FROM produtos
GROUP BY categoria;

SELECT * FROM produtos;
SELECT * FROM movimentacoes;
SELECT * FROM vw_produtos;
