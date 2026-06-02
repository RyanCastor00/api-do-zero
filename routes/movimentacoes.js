const express = require('express');
const router = express.Router();
const db = require('../db');

router.get('/', (req, res) => {
    db.query('SELECT * FROM movimentacoes', (err, resultados) => {
        if (err) {
            return res.status(500).json(err);
        }
        res.json(resultados);
    });
});

router.post('/', (req, res) => {
    const { quantidade_chegou, id_produto } = req.body;
    const sql = 'INSERT INTO movimentacoes (quantidade_chegou, id_produto) VALUES (?, ?)';
    
    db.query(sql, [quantidade_chegou, id_produto], (err, resultado) => {
    if (err) {
        return res.status(500).json(err);
    }
    res.status(201).json({
        mensagem: 'Entrada de produto registrada com sucesso!',
        IdInserido: resultado.insertId
     });
  });
});


module.exports = router;