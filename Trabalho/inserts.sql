-- -----------------------------------------------------
-- Procedure `SecondChances`.`Produto`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_produto (
    IN p_referncc INT,
    IN p_nome VARCHAR(45),
    IN p_categoria VARCHAR(45),
    IN p_stock INT,
    IN p_preço DECIMAL(10,2),
    IN p_tamanho VARCHAR(5),
    IN p_cor VARCHAR(15)
)
BEGIN
    INSERT INTO produto
    (refernc, nome, categoria, stock, preço, tamanho, cor)
    VALUES 
    (p_referncc, p_nome, p_categoria, p_stock, p_preço, p_tamanho, p_cor);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Cliente`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_cliente (
    IN p_id INT,
    IN p_nome VARCHAR(45),
    IN p_NIF CHAR(9),
    IN p_rua VARCHAR(100),
    IN p_localidade VARCHAR(45),
    IN p_codigo_postal CHAR(8),
    IN p_cidade VARCHAR(45),
    IN p_contacto CHAR(9),
    IN p_email VARCHAR(50)
)
BEGIN
    INSERT INTO Cliente
    (id, nome, NIF, rua, localidade, codig_pst, cidade, contacto, email)
    VALUES 
    (p_id, p_nome, p_NIF, p_rua, p_localidade, p_codigo_postal, p_cidade, p_contacto, p_email);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Loja`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_loja (
    IN p_id INT,
    IN p_hor_abert TIME,
    IN p_hor_fech TIME,
    IN p_email VARCHAR(50),
    IN p_localizacao VARCHAR(45),
    IN p_contacto CHAR(9)
)
BEGIN
    INSERT INTO loja
    (id, horário_abert, horário_fech, email, localização, contacto)
    VALUES 
    (p_id, p_hor_abert, p_hor_fech, p_email, p_localizacao, p_contacto);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Funcionario`
-- -----------------------------------------------------


DELIMITER //
CREATE PROCEDURE insere_funcionario (
    IN p_id INT,
    IN p_nome VARCHAR(255),
    IN p_cargo ENUM('Administrador','Balcão','Coordenador de Pedidos','Armazém'),
    IN p_loja_id INT
)
BEGIN
    INSERT INTO Funcionário
    (id, nome, cargo, Loja_id)
    VALUES 
    (p_id, p_nome, p_cargo, p_loja_id);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Venda`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_venda (
    IN p_nr_vend INT,
    IN p_preço_ttl DECIMAL(10,2),
    IN p_mtd_pgmt VARCHAR(45),
    IN p_rating CHAR(1),
    IN p_data_venda DATE,
    IN p_Cliente_id INT,
    IN p_Funcionário_id INT
)
BEGIN
    INSERT INTO venda
    (nr_vend, preço_ttl, mtd_pgmt, rating, data_venda, Cliente_id, Funcionário_id)
    VALUES 
    (p_nr_vend, p_preço_ttl, p_mtd_pgmt, p_rating, p_data_venda, p_Cliente_id, p_Funcionário_id);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Fornecedor`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_fornecedor (
    IN p_id INT,
    IN p_nome VARCHAR(45),
    IN p_rua VARCHAR(100),
    IN p_localidade VARCHAR(45),
    IN p_codig_pst CHAR(8),
    IN p_cidade VARCHAR(45),
    IN p_contacto CHAR(9),
    IN p_email VARCHAR(50)
)
BEGIN
    INSERT INTO fornecedor
    (id, nome, rua, localidade, codig_pst, cidade, contacto, email)
    VALUES 
    (p_id, p_nome, p_rua, p_localidade, p_codig_pst, p_cidade, p_contacto, p_email);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Encomenda`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_encomenda (
    IN p_id INT,
    IN p_preço_ttl DECIMAL(10,2),
    IN p_mtd_pgmt VARCHAR(45),
    IN p_rating CHAR(1),
    IN p_rua VARCHAR(100),
    IN p_localidade VARCHAR(45),
    IN p_codigo_postal CHAR(8),
    IN p_cidade VARCHAR(45),
    IN p_data_realiz DATE,
    IN p_data_entrg DATE,
    IN p_estado ENUM('Confirmada', 'Enviada', 'Em trânsito', 'Entregue'),
    IN p_Cliente_id INT,
    IN p_Funcionário_id INT
)
BEGIN
    INSERT INTO encomenda
    (id, preço_ttl, mtd_pgmt, rating, rua, localidade, codig_pst, cidade, data_realiz, data_entrg, estado, Cliente_id, Funcionário_id)
    VALUES 
    (p_id, p_preço_ttl, p_mtd_pgmt, p_rating, p_rua, p_localidade, p_codigo_postal, p_cidade, p_data_realiz, p_data_entrg, p_estado, p_Cliente_id, p_Funcionário_id);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Produto_dado_Fornecedor`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_prdt_frncdr (
    IN p_Produto_refernc INT,
    IN p_Fornecedor_id INT
)
BEGIN
    INSERT INTO Produto_dado_Fornecedor
    (Produto_refernc, Fornecedor_id)
    VALUES 
    (p_Produto_refernc, p_Fornecedor_id);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Venda_tem_Produto`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_vnd_prdt (
    IN p_Venda_nr_vend INT,
    IN p_Produto_refernc INT
)
BEGIN
    INSERT INTO Venda_tem_Produto
    (Venda_nr_vend, Produto_refernc)
    VALUES 
    (p_Venda_nr_vend, p_Produto_refernc);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`Encomenda_tem_Produto`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_encmd_prdt (
    IN p_Encomenda_id INT,
    IN p_Produto_refernc INT
)
BEGIN
    INSERT INTO Encomenda_tem_Produto
    (Encomenda_id, Produto_refernc)
    VALUES 
    (p_Encomenda_id, p_Produto_refernc);
END //
DELIMITER ;

-- -----------------------------------------------------
-- Procedure `SecondChances`.`contacto_Funcionário`
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE insere_cntct_func (
    IN p_contacto CHAR(9),
    IN p_Funcionário_id INT
)
BEGIN
    INSERT INTO contacto_Funcionário
    (contacto, Funcionário_id)
    VALUES 
    (p_contacto, p_Funcionário_id);
END //
DELIMITER ;
