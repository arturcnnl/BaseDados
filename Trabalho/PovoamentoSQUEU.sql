-- Universidade do Minho
-- Bases de Dados 22/23
-- SecondChances

USE SecondChances;

-- Povoamento da tabela Produto
INSERT INTO Produto
		(refernc, nome, categoria, stock, preço, tamanho, cor)
        VALUES 
		(1, 'Camisa', 'Roupa', 20, 15.99, 'M', 'Azul'),
		(2, 'Jeans', 'Roupa', 15, 29.99, 'L', 'Preto'),
		(3, 'Sapatilhas Desportivas', 'Calçado', 10, 59.99, '42', 'Branco'),
		(4, 'Vestido Floral', 'Roupa', 8, 19.99, 'S', 'Vermelho'),
		(5, 'Mocassins', 'Calçado', 12, 39.99, '40', 'Marrom'),
		(6, 'Casaco de Cabedal', 'Roupa', 5, 49.99, 'XL', 'Preto'),
		(7, 'Calças de Fato', 'Roupa', 18, 24.99, 'M', 'Azul'),
		(8, 'Sapatilha', 'Calçado', 6, 39.99, '38', 'Rosa'),
		(9, 'Blusa', 'Roupa', 10, 14.99, 'M', 'Cinza'),
		(10, 'Sapato de Salto Alto', 'Calçado', 3, 39.99, '39', 'Preto')
        ;
        
-- Povoamento da tabela Cliente
INSERT INTO Cliente 
		(id, nome, NIF, rua, localidade, codig_pst, cidade, contacto, email)
		VALUES
		(1, 'João Silva', '567123456', 'Rua das Flores', 'Odivelas', '4352-001', 'Lisboa', '987654321', 'joao@gmail.com'),
		(2, 'Maria Santos', '679654321', 'Avenida da Liberdade', 'Matosinhos', '3452-001', 'Porto', '993456789', 'maria@gmail.com'),
		(3, 'Pedro Almeida', '256987654', 'Rua Senhora do Carmo', 'Celeirós', '4864-001', 'Braga', '987654301', 'pedro@gmail.com'),
		(4, 'Ana Oliveira', '594321987', 'Rua do Comércio', 'Olhão', '4909-001', 'Faro', '654321987', 'ana@gmail.com'),
		(5, 'José Pereira', '246789012', 'Praça da República', 'Condeixa-a-Nova', '4986-001', 'Coimbra', '909987654', 'jose@gmail.com'),
		(6, 'Sofia Fernandes', '864012345', 'Avenida dos Aliados', 'Porto', '4986-356', 'Porto', '989012345', 'sofia@gmail.com'),
		(7, 'Miguel Costa', '368456789', 'Rua do Castelo', 'Valeverde', '4912-456', 'Évora', '964567890', 'miguel@gmail.com'),
		(8, 'Inês Ramos', '584876543', 'Praia da Rocha', 'Portimão', '4872-457', 'Faro', '908765432', 'ines@gmail.com'),
		(9, 'Luís Carvalho', '489234567', 'Rua Central', 'Pereira', '4829-321', 'Bragança', '967890123', 'luis@gmail.com'),
		(10, 'Carolina Sousa', '077890123', 'Rua da Ponte Seca', 'Vila-Fria', '4902-373', 'Viana do Castelo', '901234867', 'carolina@gmail.com')
        ;


-- Povoamento da tabela Loja
INSERT INTO Loja 
		(id, horário_abert, horário_fech, email, localização, contacto)
		VALUES
		(1, '09:00:00', '18:00:00', 'scndchances_lisboa@gmail.com', 'Avenida da Liberdade, Lisboa', '923477789'),
		(2, '10:00:00', '19:00:00', 'scndchances_porto@gmail.com', 'Rua de Santa Catarina, Porto', '987654329');



-- Povoamento da tabela Funcionário
INSERT INTO Funcionário (id, nome, cargo, Loja_id)
		VALUES
		(1, 'Luísa Borges', 'Administrador', 1),
        (2, 'Antónia Vale', 'Administrador', 2),
		(3, 'Ana Silva', 'Balcão', 1),
		(4, 'Pedro Santos','Balcão', 1),
		(5, 'Marta Costa','Coordenador de Pedidos', 1),
		(6, 'Rui Almeida', 'Armazém', 1),
		(7, 'Sofia Pereira', 'Armazém', 1),
		(8, 'Carlos Ferreira', 'Balcão', 2),
		(9, 'Inês Oliveira', 'Balcão', 2),
		(10, 'João Rodrigues','Coordenador de Pedidos', 2),
		(11, 'Maria Santos', 'Armazém', 2),
		(12, 'André Costa', 'Armazém', 2);
        
        
-- Povoamento da tabela Venda
INSERT INTO Venda (nr_vend, preço_ttl, mtd_pgmt, rating, data_venda, Cliente_id, Funcionário_id)
		VALUES
		(1, 94.97, 'Cartão de crédito', '5', '2023-03-01', 1, 3),
		(2, 29.99, 'Dinheiro', '4', '2023-03-02', 2, 4),
		(3, 65.98, 'Transferência bancária', '5', '2023-03-03', 3, 9),
		(4, 39.99, 'Cartão de débito', '5', '2023-03-04', 4, 3),
		(5, 75.98, 'Dinheiro', '3', '2023-03-05', 5, 8),
		(6, 19.99, 'Cartão de crédito', '4', '2023-03-06', 6, 8),
		(7, 29.99, 'Dinheiro', '4', '2023-03-07', 7, 9),
		(8, 44.98, 'Transferência bancária', NULL, '2023-03-08', 8, 4),
		(9, 29.99, 'Cartão de débito', '5', '2023-03-09', 9, 3),
		(10, 29.99, 'Dinheiro', NULL, '2023-03-10', 10, 8);
    

-- Povoamento da tabela Fornecedor
INSERT INTO Fornecedor (id, nome, rua, localidade, codig_pst, cidade, contacto, email)
		VALUES
		(1, 'João Freitas', 'Rua das Flores', 'Odivelas', '4576-635', 'Lisboa', '923456789', 'joaosilva@gmail.com'),
		(2, 'Ana Santos', 'Avenida da Liberdade', 'Matosinhos', '4536-291', 'Porto', '987654321', 'anasantos@gmail.com'),
		(3, 'Pedro Almeida', 'Rua das Oliveiras', 'Braga', '4637-345', 'Braga', '956789123', 'pedroalmeida@gmail.com'),
		(4, 'Marta Oliveira', 'Rua do Comércio', 'Olhão', '3572-200', 'Faro', '921654987', 'martaoliveira@gmail.com'),
		(5, 'Rui Pereira', 'Avenida Central', 'Coimbra', '4389-352', 'Coimbra', '954987321', 'ruipereira@gmail.com');

-- Povoamento da tabela Encomenda 
INSERT INTO Encomenda (id, preço_ttl, mtd_pgmt, rating, rua, localidade, codig_pst, cidade, data_realiz, data_entrg, estado, Cliente_id, Funcionário_id)
		VALUES
		(1, 134.97, 'Transferência Bancária', '4', 'Rua das Flores', 'Odivelas', '4352-001', 'Lisboa', '2023-03-18', '2023-04-12', 'Entregue', 1, 10),
		(2, 45.98, 'Cartão de Crédito', '4', 'Avenida dos Aliados', 'Porto', '4986-356', 'Porto', '2023-03-02', '2023-03-29', 'Entregue', 6, 5),
		(3, 69.98, 'Dinheiro', NULL, 'Praia da Rocha', 'Portimão', '4872-457', 'Faro', '2023-02-24', NULL, 'Em trânsito', 8, 5),
		(4, 19.99, 'Transferência Bancária', NULL, 'Rua do Comércio', 'Olhão', '4909-001', 'Faro', '2023-10-21', NULL, 'Confirmada', 4, 10),
		(5, 19.99, 'Cartão de Crédito', NULL, 'Rua Senhora do Carmo', 'Celeirós', '4864-001', 'Braga', '2023-03-22', NULL, 'Enviada', 3, 10);

-- Povoamento da tabela Produto_dado_Fornecedor

INSERT INTO Produto_dado_Fornecedor (Produto_refernc, Fornecedor_id)
		VALUES
        (1,2),
        (2,5),
        (3,4),
        (4,2),
        (5,1),
        (6,3),
        (7,2),
        (8,3),
        (9,4),
        (10,5);
   
 -- Povoamento da tabela Venda_tem_Produto

INSERT INTO Venda_tem_Produto (Venda_nr_vend, Produto_refernc)
		VALUES
        (1,8),
        (1,9),
        (1,10),
        (2,2),
        (3,1),
        (3,6),
        (4,5),
        (5,1),
        (5,3),  
		(6,4),
        (7,2),
        (8,7),
        (8,4),
        (9,2),
        (10,2);
   
   
-- Povoamento da tabela Encomenda_tem_Produto

INSERT INTO Encomenda_tem_Produto (Encomenda_id, Produto_refernc)
		VALUES
        (3,2),
        (3,10),
        (1,6),
        (1,7),
        (1,3),
        (2,1),
        (2,2),
        (4,4),
        (5,4);
        
-- Povoamento da tabela contacto_Funcionário

INSERT INTO contacto_Funcionário (contacto, Funcionário_id)
		VALUES
        ('911111111', 1),
		('911111112', 1),
		('922222222', 2),
		('922222223', 2),
		('912345118', 3),
		('912345119', 3),
		('919876543', 4),
		('919876544', 4),
		('926543789', 5),
		('926543790', 5),
		('914567890', 6),
		('914567891', 6),
		('911234567', 7),
		('911234568', 7),
		('925678901', 8),
		('925678902', 8),
		('919012345', 9),
		('919012346', 9),
		('932345678', 10),
		('932345679', 10),
		('927890123', 11),
		('927890124', 11),
		('931234567', 12),
		('931234568', 12);
				