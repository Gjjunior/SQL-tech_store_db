USE tech_store_db;

INSERT INTO categorias (nome_categoria, setor)
VALUES
	('Eletrônicos', 'tecnologia'),
	('Manutenção', 'operação'),
    ('Peças', 'hardware'),
    ('Sistemas', 'desenvolvimento'),
    ('Redes', 'Infraestrutura');

INSERT INTO clientes (nome_completo, email, cidade)
VALUES
	('Gilmar Junio Oliveira dos Santos', 'gjjunior22@gmail.com', 'Belo Horizonte'),
	('Carlos Henrique Souza', 'carlos.souza@email.com', 'Belo Horizonte'),
	('Mariana Oliveira Costa', 'mariana.costa@email.com', 'São Paulo'),
	('Lucas Ferreira Santos', 'lucas.ferreira@email.com', 'Curitiba'),
	('Beatriz Almeida Rocha', 'beatriz.rocha@email.com', 'Rio de Janeiro'),
	('Rafael Mendes Lima', 'rafael.lima@email.com', 'Brasília');
    
INSERT INTO produtos (nome_produto, fabricante, preco, estoque, categorias_id)
VALUES
	('Monitor 14 polegadas', 'ASUS', 700.00, 6, 1),
	('Pasta Térmica para Processador', 'Cooler Master', 39.90, 50, 2),
    ('Licença Windows 11 Pro', 'Microsoft', 899.00, 10, 4),
    ('Memoria RAM', 'Kingston', 220.00, 15, 3),
    ('Teclado Mecanico', 'Redragon', 280.00, 12, 1),
    ('Roteador Wi-Fi 6', 'TP-Link', 399.90, 10, 5),
    ('Licença Kaspersky Standard', 'Kaspersky', 129.90, 25, 4),
    ('Processador Ryzen 5 5600', 'AMD', 799.90, 8, 3),
    ('Switch de Rede', 'TP-Link', 450.00, 10, 5),
    ('Kit de Ferramentas para Computador', 'iFixit', 189.90, 10, 2);
    
INSERT INTO vendas (clientes_id, produtos_id, quantidade, data_venda)
VALUES
	(1, 2, 4, '2026-11-30'),
	(1, 5, 1, '2026-11-30'),
    (6, 3, 2, '2026-11-30'),
    (2, 1, 4, '2026-11-30'),
    (5, 6, 1, '2026-11-30'),
    (3, 4, 2, '2026-11-30'),
    (6, 1, 3, '2026-11-30'),
    (2, 5, 2, '2026-11-30');
   
	
		