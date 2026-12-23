USE tech_store_db;

-- Analista de dados: somente consulta em todas as tabelas
GRANT SELECT
ON tech_store_db.*
TO 'analista_dados'@'localhost';


-- Operador da loja: consulta, inserção e atualização em vendas
GRANT SELECT, INSERT, UPDATE
ON tech_store_db.vendas
TO 'operador_loja'@'localhost';


-- Operador da loja: consulta, inserção e atualização em produtos
GRANT SELECT, INSERT, UPDATE
ON tech_store_db.produtos
TO 'operador_loja'@'localhost';


-- Recarregar privilégios
FLUSH PRIVILEGES;

