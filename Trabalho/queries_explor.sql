-- Consultar os dados de um cliente <-------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS dados_cliente;

DELIMITER //
CREATE PROCEDURE dados_cliente (IN contacto CHAR(9))
BEGIN
	SELECT * FROM cliente WHERE cliente.contacto = contacto;
END //
DELIMITER ;

-- CALL dados_cliente ('987654301');


-- Verificar todos os produtos/inventário <-------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS todos_produto ;

DELIMITER //
CREATE PROCEDURE todos_produto ()
BEGIN
	SELECT * FROM produto;
END //
DELIMITER ;

-- CALL todos_produto ();



-- Verificar disponibilidade/stock de um produto <-------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS verificar_disponibilidade_produto;

DELIMITER //
CREATE PROCEDURE verificar_disponibilidade_produto (IN nome VARCHAR(45))
BEGIN
	SELECT refernc, stock FROM produto WHERE produto.nome = nome;
END //
DELIMITER ;

-- CALL verificar_disponibilidade_produto ('Mocassins');
-- CALL verificar_disponibilidade_produto ('Blusa');

-- Verificar preço de um produto <-------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS verificar_preco_produto;

DELIMITER //
CREATE PROCEDURE verificar_preco_produto (IN refernc INT)
BEGIN
	SELECT nome, preço FROM produto WHERE produto.refernc = refernc;
END //
DELIMITER ;

-- CALL verificar_preco_produto ('2');
-- CALL verificar_preco_produto ('5');

-- Verificar as informações acerca de uma encomenda <-----------------------------------------------------------------
DROP PROCEDURE IF EXISTS verificar_pedido_encomenda;

DELIMITER //
CREATE PROCEDURE verificar_pedido_encomenda (IN id INT)
BEGIN
	SELECT * FROM encomenda WHERE encomenda.id = id;
END //
DELIMITER ;

-- CALL verificar_pedido_encomenda (2);
-- CALL verificar_pedido_encomenda (5);

-- Consultar quantas vendas foram feitas num certo período de tempo <--------------------------------------------------
DROP FUNCTION IF EXISTS numero_vendas_entre;

DELIMITER //
SET GLOBAL log_bin_trust_function_creators = 1;

CREATE FUNCTION numero_vendas_entre (dataInicial DATE, dataFinal DATE) RETURNS INT
BEGIN
	RETURN (SELECT COUNT(*) AS TotalVendas FROM venda v WHERE v.data_venda >= dataInicial AND v.data_venda <= dataFinal);
END //
DELIMITER ;

-- SELECT numero_vendas_entre('2023-03-02', '2023-03-08') AS TotalVendas;

-- Verificar os funcionários das diferentes lojas <--------------------------------------------------

DROP PROCEDURE IF EXISTS verificar_funcionarios;

DELIMITER //
CREATE PROCEDURE verificar_funcionarios (IN Loja_id INT)
BEGIN
	SELECT * FROM Funcionário WHERE Funcionário.Loja_id = Loja_id;
END //
DELIMITER ;

-- CALL verificar_funcionarios (1);
-- CALL verificar_funcionarios (2);

-- Verificar o funcionário que mais lucro deu <--------------------------------------------------

DROP PROCEDURE IF EXISTS verificar_funcionario_maisLucro;

DELIMITER //
CREATE PROCEDURE verificar_funcionario_maisLucro ()
BEGIN
	SELECT v.Funcionário_id AS funcionario, SUM(v.preço_ttl) AS total FROM venda v
    GROUP BY funcionario ORDER BY total DESC LIMIT 1;
END //
DELIMITER ;

-- CALL verificar_funcionario_maisLucro ();

-- Verificar a média do rating das Vendas<--------------------------------------------------

DROP PROCEDURE IF EXISTS verificar_mediaRating_Venda;

DELIMITER //
CREATE PROCEDURE verificar_mediaRating_Venda()
BEGIN
    DECLARE media_rating DECIMAL(10,1);

    SELECT SUM(rating) / COUNT(*) INTO media_rating
    FROM venda
	WHERE rating IS NOT NULL;

    SELECT media_rating AS media_rating;
END //
DELIMITER ;


-- CALL verificar_mediaRating_Venda ();

-- Verificar a média do rating das Encomenda<--------------------------------------------------

DROP PROCEDURE IF EXISTS verificar_mediaRating_Encomenda;

DELIMITER //
CREATE PROCEDURE verificar_mediaRating_Encomenda()
BEGIN
    DECLARE media_rating DECIMAL(10,1);

    SELECT SUM(rating) / COUNT(*) INTO media_rating
    FROM Encomenda
	WHERE rating IS NOT NULL;

    SELECT media_rating AS media_rating;
END //
DELIMITER ;


-- CALL verificar_mediaRating_Encomenda ();

-- Consultar quantas encomendas foram feitas num certo período de tempo <--------------------------------------------------
DROP FUNCTION IF EXISTS numero_encomendas_entre;

DELIMITER //
SET GLOBAL log_bin_trust_function_creators = 1;

CREATE FUNCTION numero_encomendas_entre (dataInicial DATE, dataFinal DATE) RETURNS INT
BEGIN
	RETURN (SELECT COUNT(*) AS TotalVendas FROM encomenda e WHERE e.data_realiz >= dataInicial AND e.data_realiz <= dataFinal);
END //
DELIMITER ;

-- SELECT numero_encomendas_entre('2023-02-24', '2023-03-18') AS TotalVendas;