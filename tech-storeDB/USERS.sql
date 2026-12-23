CREATE USER analista_dados@localhost IDENTIFIED BY '0366';

GRANT SELECT 
ON tech_store_db.* TO analista_dados@localhost;

CREATE USER operador_loja@localhost IDENTIFIED BY '0466';

GRANT SELECT, INSERT, UPDATE
ON tech_store_db.vendas TO operador_loja@localhost;
GRANT SELECT, INSERT, UPDATE
ON tech_store_db.produtos TO operador_loja@localhost;

SELECT * FROM mysql.user
