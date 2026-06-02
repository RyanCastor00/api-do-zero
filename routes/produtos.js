const express = require('express');
const router = express.Router();
const db = require('../db');

router.get('/', (req, res) => {
    db.query('SELECT * FROM produtos', (err, resultados) => {
        if (err) {
            return res.status(500).json(err);
        }
        res.json(resultados);
    });
});

router.post('/', (req, res) => {
    const { nome, quantidade, valor, categoria } = req.body;
    const sql = 'INSERT INTO produtos (nome, quantidade, valor, categoria) VALUES (?, ?, ?, ?)';
    
    db.query(sql, [nome, quantidade, valor, categoria], (err, resultado) => {
    if (err) {
        return res.status(500).json(err);
    }
    res.status(201).json({
        mensagem: 'Produto cadastrado com sucesso!',
        IdInserido: resultado.insertId
     });
  });
});



module.exports = router;