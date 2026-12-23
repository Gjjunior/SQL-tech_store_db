USE tech_store_db;

CREATE TABLE categorias (
	id INT NOT NULL AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    setor VARCHAR(50),
    PRIMARY KEY (id)
);
    
CREATE TABLE produtos (
	id INT NOT NULL AUTO_INCREMENT,
    nome_produto VARCHAR(255) NOT NULL,
    preco DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    estoque INT NOT NULL DEFAULT 0,
    categorias_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (categorias_id) REFERENCES categorias(id)
);

CREATE TABLE clientes (
	id INT NOT NULL AUTO_INCREMENT,
	nome_completo VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    cidade VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE vendas (
	id INT AUTO_INCREMENT,
    clientes_id INT NOT NULL,
    produtos_id INT NOT NULL,
    quatidade INT NOT NULL,
    data_venda DATE NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (clientes_id) REFERENCES clientes(id),
    FOREIGN KEY (produtos_id) REFERENCES produtos(id)
);


