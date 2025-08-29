-- Modificar informações CLIENTE -------------------------------------------------------------------------------------------------------------------------

-- Mudar nome -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_nome_Cliente;

DELIMITER //
CREATE PROCEDURE mudar_nome_Cliente (IN NIF CHAR(9), IN nome_novo VARCHAR(45))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.NIF = NIF);
	UPDATE cliente SET nome = nome_novo WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_nome_Cliente ('246789012', 'Margarida Vaz');


-- Mudar NIF -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_nif_cliente;

DELIMITER //
CREATE PROCEDURE mudar_nif_cliente (IN contacto CHAR(9), IN nif_novo VARCHAR(9))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.contacto = contacto);
	UPDATE cliente SET NIF = nif_novo WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_nif_cliente ('908765432', '543234007');

-- Mudar rua -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_rua_cliente;

DELIMITER //
CREATE PROCEDURE mudar_rua_cliente (IN contacto CHAR(9), IN rua_novo VARCHAR(100))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.contacto = contacto);
	UPDATE cliente SET rua = rua_novo WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_rua_cliente ('908765432', 'Rua da Pena');

-- Mudar localidade -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_localidade_cliente;

DELIMITER //
CREATE PROCEDURE mudar_localidade_cliente (IN contacto CHAR(9), IN localidade_nova VARCHAR(45))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.contacto = contacto);
	UPDATE cliente SET localidade = localidade_nova WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_localidade_cliente ('908765432', 'Senhora da Pena');

-- Mudar Código_Postal -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_codigPst_cliente;

DELIMITER //
CREATE PROCEDURE mudar_codigPst_cliente (IN contacto CHAR(9), IN codigPst_nova CHAR(8))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.contacto = contacto);
	UPDATE cliente SET codig_pst = codigPst_nova WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_codigPst_cliente ('908765432', '4200-069');

-- Mudar cidade -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_cidade_cliente;

DELIMITER //
CREATE PROCEDURE mudar_cidade_cliente (IN contacto CHAR(9), IN cidade_nova VARCHAR(45))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.contacto = contacto);
	UPDATE cliente SET cidade = cidade_nova WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_cidade_cliente ('908765432', 'Évora');

-- Mudar contacto -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_contacto_Cliente;

DELIMITER //
CREATE PROCEDURE mudar_contacto_Cliente (IN NIF CHAR(9), IN contacto_novo CHAR(9))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.NIF = NIF);
	UPDATE cliente SET contacto = contacto_novo WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_contacto_Cliente ('246789012', '910000000');

-- Mudar email -------------------------------------------------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS mudar_email_cliente;

DELIMITER //
CREATE PROCEDURE mudar_email_cliente (IN contacto CHAR(9), IN email_nova VARCHAR(50))
BEGIN
	SET @id = (SELECT id FROM cliente WHERE cliente.contacto = contacto);
	UPDATE cliente SET email = email_nova WHERE id = @id;
END //
DELIMITER ;

-- CALL mudar_email_cliente ('908765432', 'quadrados@minecraft.com');



-- Registar Novos Dados -------------------------------------------------------------------------------------------------------------------------

-- Registar novos clientes
DROP PROCEDURE IF EXISTS registar_cliente;

DELIMITER //
CREATE PROCEDURE registar_cliente (IN id INT, IN nome VARCHAR(45), IN NIF CHAR(9), IN rua VARCHAR(100), IN localidade VARCHAR(45),
									IN codig_pst CHAR(8), IN cidade VARCHAR(45), IN contacto CHAR(9), IN email VARCHAR(50))
BEGIN
	INSERT INTO cliente (id, nome, NIF, rua, localidade, codig_pst, cidade, contacto, email)
	VALUES (id, nome, NIF, rua, localidade, codig_pst, cidade, contacto, email); 
END //
DELIMITER ;

-- CALL registar_cliente(11, 'Rogério Matias', '321654987', 'Rua da Nossa Senhora', 'Senhora', '1234-098', 'Braga', '966478741', 'rogeriomatias@gmail.com');

-- Registar novos funcionários
DROP PROCEDURE IF EXISTS registar_funcionario;

DELIMITER //
CREATE PROCEDURE registar_funcionario (IN id INT, IN nome VARCHAR(255), IN cargo ENUM('Administrador', 'Balcão', 'Coordenador de Pedidos', 'Armazém'), IN Loja_id INT)
BEGIN
	INSERT INTO Funcionário (id, nome, cargo, Loja_id)
	VALUES (id, nome, cargo, Loja_id); 
END //
DELIMITER ;

-- CALL registar_funcionario(29,'Bianca Vale',2,1);

-- Registar novo produto
DROP PROCEDURE IF EXISTS registar_produto;
DELIMITER //
CREATE PROCEDURE registar_produto (refernc INT,nome VARCHAR(45),categoria VARCHAR(45), stock INT, preço DECIMAL(10,2), tamanho VARCHAR(5), cor VARCHAR(15))
BEGIN
	INSERT INTO produto (refernc, nome, categoria, stock, preço, tamanho, cor)
	VALUES (refernc, nome, categoria, stock, preço, tamanho, cor); 
END //
DELIMITER ;

-- CALL registar_produto(11, 'Casaco', 'Roupa', 7, 69.99, 'M', 'Verde');

-- Registar novo fornecedor
DROP PROCEDURE IF EXISTS registar_Fornecedor;

DELIMITER //
CREATE PROCEDURE registar_Fornecedor (IN id INT, IN nome VARCHAR(45), IN rua VARCHAR(100), IN localidade VARCHAR(45),
									IN codig_pst CHAR(8), IN cidade VARCHAR(45), IN contacto CHAR(9), IN email VARCHAR(50))
BEGIN
	INSERT INTO Fornecedor (id, nome, rua, localidade, codig_pst, cidade, contacto, email)
	VALUES (id, nome, rua, localidade, codig_pst, cidade, contacto, email); 
END //
DELIMITER ;

-- CALL registar_Fornecedor(53, 'Rodas', 'Rua do Chinelo', 'Senhora do Chinelo', '1234-053', 'Braga', '966478753', 'chinelo@gmail.com');

-- Registar novas vendas
DROP PROCEDURE IF EXISTS registar_vendas;

DELIMITER //
CREATE PROCEDURE registar_vendas (nr_vend INT, preço_ttl DECIMAL(10,2), mtd_pgmt VARCHAR(45), rating CHAR(1), data_venda DATE, Cliente_id INT, Funcionário_id INT)
BEGIN
	INSERT INTO venda (nr_vend, preço_ttl, mtd_pgmt, rating, data_venda, Cliente_id, Funcionário_id)
	VALUES (nr_vend, preço_ttl, mtd_pgmt, rating, data_venda, Cliente_id, Funcionário_id); 
END //
DELIMITER ;

-- CALL registar_vendas(11,49.99,'PayPal','4','2023-03-02',2,4);

-- Registar nova encomenda
DROP PROCEDURE IF EXISTS registar_encomenda;

DELIMITER //
CREATE PROCEDURE registar_encomenda (id INT, preço_ttl DECIMAL(10,2), mtd_pgmt VARCHAR(45), rating CHAR(1), rua VARCHAR(100), localidade VARCHAR(45), 
                                    codig_pst CHAR(8), cidade VARCHAR(45), data_realiz DATE, data_entrg DATE, 
                                    estado ENUM('Confirmada', 'Enviada', 'Em trânsito', 'Entregue'),
                                    Cliente_id INT, Funcionário_id INT)
BEGIN
	INSERT INTO encomenda (id, preço_ttl, mtd_pgmt, rating, rua, localidade, codig_pst, cidade, data_realiz, data_entrg, estado, Cliente_id, Funcionário_id)
	VALUES (id, preço_ttl, mtd_pgmt, rating, rua, localidade, codig_pst, cidade, data_realiz, data_entrg, estado, Cliente_id, Funcionário_id); 
END //
DELIMITER ;

-- CALL registar_encomenda(6,105.90,'Dinheiro','3','Rua I','Localidade I','4012-513','Cidade I','2022-09-17','2022-09-22','Entregue',1,4);
