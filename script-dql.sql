
-- =====================================================
-- PROJETO: SISTEMA DE E-COMMERCE
-- ARQUIVO: script-dql.sql
-- SGBD: MySQL 8.0+
-- OBJETIVO: Investigacoes e relatorios gerenciais
-- =====================================================

USE sistema_ecommerce;


-- =====================================================
-- INVESTIGACAO PARA SANEAMENTO (UPDATES)
-- =====================================================

-- INVESTIGACAO 1: Cliente 1.
SELECT cpf, nome, email, telefone, status_cadastro
FROM cliente
WHERE cpf = '11111111111';

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 2: Cliente 2.
SELECT cpf, nome, email, telefone, status_cadastro
FROM cliente
WHERE cpf = '22222222222';

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 3: Cliente 3.
SELECT cpf, nome, email, telefone, status_cadastro
FROM cliente
WHERE cpf = '33333333333';

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 4: Produto 1.
SELECT id_produto, nome, preco, estoque,
       data_ultima_atualizacao
FROM produto
WHERE id_produto = 1;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 5: Produto 2.
SELECT id_produto, nome, preco, estoque,
       data_ultima_atualizacao
FROM produto
WHERE id_produto = 2;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 6: Produto 3.
SELECT id_produto, nome, preco, estoque,
       data_ultima_atualizacao
FROM produto
WHERE id_produto = 3;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 7: Pedido 4.
SELECT id_pedido, cpf, status, valor_total, data_pedido
FROM pedido
WHERE id_pedido = 4;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 8: Pedido 5.
SELECT id_pedido, cpf, status, valor_total, data_pedido
FROM pedido
WHERE id_pedido = 5;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- =====================================================
-- INVESTIGACAO PARA EXPURGO (DELETES)
-- =====================================================

-- INVESTIGACAO 1: Pedido que sera expurgado.
SELECT *
FROM pedido
WHERE id_pedido = 5;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 2: Itens vinculados ao pedido 5.
SELECT *
FROM item_pedido
WHERE id_pedido = 5;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 3: Pagamento vinculado ao pedido 5.
SELECT *
FROM pagamento
WHERE id_pedido = 5;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.


-- INVESTIGACAO 4: Conferencia conjunta das dependencias.
SELECT
    p.id_pedido,
    p.status,
    ip.id_item,
    ip.id_produto,
    pg.id_pagamento,
    pg.status AS status_pagamento
FROM pedido p
LEFT JOIN item_pedido ip
    ON p.id_pedido = ip.id_pedido
LEFT JOIN pagamento pg
    ON p.id_pedido = pg.id_pedido
WHERE p.id_pedido = 5;

-- Resultado encontrado:
-- PREENCHER COM O RESULTADO REAL DO MYSQL.

-- ORDEM SEGURA DE EXCLUSAO:
-- 1. item_pedido
-- 2. pagamento
-- 3. pedido


-- =====================================================
-- ETAPA 3: RELATORIOS GERENCIAIS
-- =====================================================


-- 3.1 RELATORIO DE CRUZAMENTO COMPLETO
-- Pergunta de negocio:
-- Quais clientes realizaram pedidos e quais produtos
-- foram comprados, considerando valores e datas?

SELECT
    c.nome AS cliente,
    p.id_pedido,
    p.data_pedido,
    p.status AS status_pedido,
    pr.nome AS produto,
    ip.quantidade,
    ip.preco_unitario,
    (ip.quantidade * ip.preco_unitario) AS subtotal,
    p.valor_total
FROM cliente c
INNER JOIN pedido p
    ON c.cpf = p.cpf
INNER JOIN item_pedido ip
    ON p.id_pedido = ip.id_pedido
INNER JOIN produto pr
    ON ip.id_produto = pr.id_produto
ORDER BY
    p.data_pedido DESC,
    p.valor_total DESC;

-- Resultado do relatorio:
-- PREENCHER COM O RESULTADO TABULAR REAL DO MYSQL.


-- 3.2 RELATORIO DE OCIOSIDADE
-- Pergunta de negocio:
-- Quais clientes possuem cadastro, mas nunca realizaram
-- pedidos na loja?

SELECT
    c.cpf,
    c.nome,
    c.email,
    c.data_cadastro
FROM cliente c
LEFT JOIN pedido p
    ON c.cpf = p.cpf
LEFT JOIN item_pedido ip
    ON p.id_pedido = ip.id_pedido
WHERE p.id_pedido IS NULL
ORDER BY c.nome ASC;

-- Resultado do relatorio:
-- PREENCHER COM O RESULTADO TABULAR REAL DO MYSQL.


-- 3.3 RELATORIO DE INDICADORES E AGRUPAMENTO
-- Pergunta de negocio:
-- Quais categorias apresentam maior volume de vendas
-- e maior faturamento na loja?

SELECT
    ca.nome AS categoria,
    COUNT(DISTINCT p.id_pedido) AS quantidade_pedidos,
    SUM(ip.quantidade) AS unidades_vendidas,
    SUM(ip.quantidade * ip.preco_unitario) AS faturamento,
    AVG(ip.preco_unitario) AS preco_medio
FROM categoria ca
INNER JOIN produto pr
    ON ca.id_categoria = pr.id_categoria
INNER JOIN item_pedido ip
    ON pr.id_produto = ip.id_produto
INNER JOIN pedido p
    ON ip.id_pedido = p.id_pedido
GROUP BY
    ca.id_categoria,
    ca.nome
ORDER BY
    faturamento DESC;

-- Resultado do relatorio:
-- PREENCHER COM O RESULTADO TABULAR REAL DO MYSQL.


-- =====================================================
-- FIM DO SCRIPT DQL
-- =====================================================
