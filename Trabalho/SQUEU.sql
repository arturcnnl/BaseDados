-- Universidade do Minho
-- Bases de Dados 22/23
-- SecondChances
-- -----------------------------------------------------
-- DATABASE SecondChances
-- -----------------------------------------------------
CREATE DATABASE SecondChances 
		DEFAULT CHARSET=utf8mb4
	DEFAULT ENCRYPTION='N';
    
-- Indicação da base de dados do trabalho
USE SecondChances;
-- -----------------------------------------------------
-- Table `SecondChances`.`Produto`
-- -----------------------------------------------------
CREATE TABLE Produto (
  refernc INT NOT NULL,
  nome VARCHAR(45) NOT NULL,
  categoria VARCHAR(45) NOT NULL,
  stock INT NOT NULL,
  preço DECIMAL(10,2) NOT NULL,
  tamanho VARCHAR(5) NOT NULL,
  cor VARCHAR(15) NOT NULL,
	PRIMARY KEY (refernc)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;


-- -----------------------------------------------------
-- Table `SecondChances`.`Cliente`
-- -----------------------------------------------------
CREATE TABLE Cliente (
  id INT NOT NULL,
  nome VARCHAR(45) NOT NULL,
  NIF CHAR(9) NOT NULL UNIQUE,
  rua VARCHAR(100) NOT NULL,
  localidade VARCHAR(45) NOT NULL,
  codig_pst CHAR(8) NOT NULL,
  cidade VARCHAR(45) NOT NULL,
  contacto CHAR(9) NOT NULL,
  email VARCHAR(50) NOT NULL,
	PRIMARY KEY (id)
  )
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;
  


-- -----------------------------------------------------
-- Table `SecondChances`.`Loja`
-- -----------------------------------------------------
CREATE TABLE Loja (
  id INT NOT NULL,
  horário_abert TIME NOT NULL,
  horário_fech TIME NOT NULL,
  email VARCHAR(50) NOT NULL,
  localização VARCHAR(45) NOT NULL,
  contacto CHAR(9) NOT NULL,
	PRIMARY KEY (id)
  )
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`Funcionário`
-- -----------------------------------------------------
CREATE TABLE Funcionário (
  id INT NOT NULL,
  nome VARCHAR(255) NOT NULL,
  cargo ENUM('Administrador', 'Balcão', 'Coordenador de Pedidos', 'Armazém') NOT NULL,
  Loja_id INT NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (Loja_id)
		REFERENCES Loja(id)
)
ENGINE = InnoDB
DEFAULT CHARSET=utf8mb4;
-- -----------------------------------------------------
-- Table `SecondChances`.`Venda`
-- -----------------------------------------------------
CREATE TABLE Venda (
  nr_vend INT NOT NULL,
  preço_ttl DECIMAL(10,2) NOT NULL,
  mtd_pgmt VARCHAR(45) NOT NULL,
  rating CHAR(1) NULL,
  data_venda DATE NOT NULL,
  Cliente_id INT NOT NULL,
  Funcionário_id INT NOT NULL,
	PRIMARY KEY (nr_vend),
	FOREIGN KEY (Cliente_id)
		REFERENCES Cliente(id),
	FOREIGN KEY (Funcionário_id)
		REFERENCES Funcionário(id)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`Fornecedor`
-- -----------------------------------------------------
CREATE TABLE Fornecedor (
  id INT NOT NULL,
  nome VARCHAR(45) NOT NULL,
  rua VARCHAR(100) NOT NULL,
  localidade VARCHAR(45) NOT NULL,
  codig_pst CHAR(8) NOT NULL,
  cidade VARCHAR(45) NOT NULL,
  contacto CHAR(9) NOT NULL,
  email VARCHAR(50) NOT NULL,
	PRIMARY KEY (id)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`Encomenda`
-- -----------------------------------------------------
CREATE TABLE Encomenda (
  id INT NOT NULL,
  preço_ttl DECIMAL(10,2) NOT NULL,
  mtd_pgmt VARCHAR(45) NOT NULL,
  rating CHAR(1) NULL,
  rua VARCHAR(100) NOT NULL,
  localidade VARCHAR(45) NOT NULL,
  codig_pst CHAR(8) NOT NULL,
  cidade VARCHAR(45) NOT NULL,
  data_realiz DATE NOT NULL,
  data_entrg DATE NULL,
  estado ENUM('Confirmada', 'Enviada', 'Em trânsito', 'Entregue') NOT NULL,
  Cliente_id INT NOT NULL,
  Funcionário_id INT NOT NULL,
	PRIMARY KEY (id),
	FOREIGN KEY (Cliente_id)
		REFERENCES Cliente (id),
	FOREIGN KEY (Funcionário_id)
		REFERENCES Funcionário (id)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`Produto_dado_Fornecedor`
-- -----------------------------------------------------
CREATE TABLE Produto_dado_Fornecedor (
  Produto_refernc INT NOT NULL,
  Fornecedor_id INT NOT NULL,
	PRIMARY KEY (Produto_refernc, Fornecedor_id),
    FOREIGN KEY (Produto_refernc)
		REFERENCES Produto(refernc),
    FOREIGN KEY (Fornecedor_id)
		REFERENCES Fornecedor(id)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`Venda_tem_Produto`
-- -----------------------------------------------------
CREATE TABLE Venda_tem_Produto (
  Venda_nr_vend INT NOT NULL,
  Produto_refernc INT NOT NULL,
	PRIMARY KEY (Venda_nr_vend, Produto_refernc),
	FOREIGN KEY (Venda_nr_vend)
		REFERENCES Venda(nr_vend),
    FOREIGN KEY (Produto_refernc)
		REFERENCES Produto(refernc)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`Encomenda_tem_Produto`
-- -----------------------------------------------------
CREATE TABLE Encomenda_tem_Produto (
  Encomenda_id INT NOT NULL,
  Produto_refernc INT NOT NULL,
	PRIMARY KEY (Encomenda_id, Produto_refernc),
    FOREIGN KEY (Encomenda_id)
		REFERENCES Encomenda(id),
    FOREIGN KEY (Produto_refernc)
		REFERENCES Produto(refernc)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

-- -----------------------------------------------------
-- Table `SecondChances`.`contacto_Funcionário`
-- -----------------------------------------------------
CREATE TABLE contacto_Funcionário (
  contacto CHAR(9) NOT NULL,
  Funcionário_id INT NOT NULL,
	PRIMARY KEY (contacto, Funcionário_id),
	FOREIGN KEY (Funcionário_id)
		REFERENCES Funcionário(id)
)
		ENGINE = InnoDB
	DEFAULT CHARSET=utf8mb4;

