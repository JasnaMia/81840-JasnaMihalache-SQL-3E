
--	SELECT User , Host FROM mysql . user

USE VENTA_VINO;

---	crear user
CREATE USER 'Jasna Mihalache'@'localhost' IDENTIFIED BY '123';

---	permisos
GRANT ALTER ON VENTA_VINO.* TO 'Jasna Mihalache'@'localhost';
GRANT SELECT ON VENTA_VINO.* TO 'Jasna Mihalache'@'localhost';
GRANT INSERT ON VENTA_VINO.* TO 'Jasna Mihalache'@'localhost';
GRANT UPDATE ON VENTA_VINO.* TO 'Jasna Mihalache'@'localhost';
GRANT EXECUTE ON VENTA_VINO.* TO 'Jasna Mihalache'@'localhost';
GRANT CREATE VIEW ON VENTA_VINO.* TO 'Jasna Mihalache'@'localhost';


------	TRANSACCION
START TRANSACTION;
	CALL p_Inserta_Factura (8, '2025-11-01', 9, 9, 5, 2);
    
    CALL p_Inserta_Stock (19, 300, 1500, 8, 2);
    
ROLLBACK; 

COMMIT;

select * from factura where numero_factura >= 11;

select * from detalle_factura where numero_factura >= 11;

select * from stock  where id_stock >= 21;

select * from stock  where id_producto = 9;

select * from LOGS_STOCK where	id_log_stock >= 41;

