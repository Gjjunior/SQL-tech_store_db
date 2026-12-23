USE tech_store_db;
-- Primeira Consulta: produtos ativos com filtro
SELECT *
FROM produtos
WHERE ativo = 1
    AND (estoque < 15 OR preco > 300)
    AND categorias_id IN (1, 3, 5)
ORDER BY preco DESC;

-- Segunda Consulta: Buscando clientes por caracteres expecificos 
SELECT
    id,
    nome_completo,
    email,
    cidade
FROM clientes
WHERE cidade LIKE '%Belo Horizonte%';

SELECT
    id,
    nome_completo,
    email
FROM clientes
WHERE nome_completo LIKE '%Silva%'
    OR email LIKE '%gmail%';

SELECT
    id,
    nome_produto,
    fabricante,
    preco
FROM produtos
WHERE nome_produto LIKE '%Memória%'
    OR fabricante LIKE '%Kingston%';

-- Terceira Consulta - formatação de consultas
SELECT
    id,
    UPPER(nome_completo) AS Nome_padronizado,
    email,
    cidade
FROM clientes;

SELECT
    CONCAT(
        UPPER(nome_completo),
        ' - ',
        cidade
    ) AS Cliente_Localizacao
FROM clientes;

SELECT
    id AS Codigo_venda,
    clientes_id AS Cliente,
    produtos_id AS Produto,
    quantidade AS Quantidade,
    DATE_FORMAT(data_venda, '%d/%m/%Y') AS Data_formatada
FROM vendas;

SELECT
    id AS Codigo_venda,
    MONTH(data_venda) AS Mes,
    YEAR(data_venda) AS Ano,
    quantidade AS Quantidade
FROM vendas;

-- quarta consulta - quantos produtos tem registrado
-- quantas vendas foram registradas
-- quantos clientes existem cadastrados 

SELECT
    COUNT(*) AS Total_produtos
FROM produtos;

SELECT
    COUNT(*) AS Total_clientes
FROM clientes;

SELECT
    COUNT(*) AS Total_vendas
FROM vendas;

SELECT
    COUNT(*) AS Total_produtos_ativos
FROM produtos
WHERE ativo = 1;

SELECT
    clientes_id AS Cliente,
    COUNT(*) AS Total_compras
FROM vendas
WHERE clientes_id = 1
GROUP BY clientes_id;

 