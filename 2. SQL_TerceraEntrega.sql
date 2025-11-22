/*
creacion de una base de datos para la venta de vinos, se realiza el control del stock por producto antes de vender.
Se registran los clientes que compraron los vinos
*/
CREATE DATABASE VENTA_VINO;

USE VENTA_VINO;


--	*************************************************************************************************************************
--	=================================================	Creacion de tablas	=================================================
--	*************************************************************************************************************************

CREATE TABLE CLIENTE (
	id_cliente INT AUTO_INCREMENT NOT NULL,
	nombre VARCHAR(80) NOT NULL,
	tipo_documento VARCHAR(80) NOT NULL,
	numero_documento VARCHAR(20) NOT NULL,
	direccion VARCHAR(180),
	tlf_celular VARCHAR(20),
	mail VARCHAR(80)  NOT NULL,
    fecha DATETIME DEFAULT (CURRENT_TIMESTAMP),
	PRIMARY KEY (id_cliente)
);


CREATE TABLE PRODUCTO (
	id_producto INT AUTO_INCREMENT NOT NULL,
	nombre VARCHAR(80)  NOT NULL,
	tipo  VARCHAR(20)  NOT NULL,
	anio INT,
	descripcion VARCHAR(100)  NOT NULL,
	id_usuario INT,
	PRIMARY KEY (id_producto)
);


CREATE TABLE STOCK (
	id_stock INT AUTO_INCREMENT NOT NULL,
	id_producto INT NOT NULL,
	cantidad INT NOT NULL,
	precio DECIMAL(10,2),
	dscto DECIMAL(5,2 ) NULL,
    fecha DATETIME DEFAULT (CURRENT_TIMESTAMP),
    id_usuario INT,
	PRIMARY KEY (id_stock),
	FOREIGN KEY (id_producto) REFERENCES PRODUCTO(id_producto)
);


CREATE TABLE FACTURA (
	numero_factura INT AUTO_INCREMENT NOT NULL,
	id_cliente INT NOT NULL,
	fecha DATE,
    id_usuario INT,
	PRIMARY KEY (numero_factura), 
	FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente)
);


CREATE TABLE DETALLE_FACTURA (
	id_detalle_factura INT AUTO_INCREMENT NOT NULL,
	numero_factura INT NOT NULL,
	id_stock INT NOT NULL,
	id_producto INT NOT NULL,
	cantidad INT NOT NULL,
	precio DECIMAL(10,2) NOT NULL,
	sub_total DECIMAL(10,2) NULL,
	PRIMARY KEY (id_detalle_factura, numero_factura),
	FOREIGN KEY (id_stock) REFERENCES STOCK(id_stock),
	FOREIGN KEY (id_producto) REFERENCES PRODUCTO(id_producto)
);


--	*************************************************************************************************************************
--	=================================================	Tablas de usuario	=================================================
--	*************************************************************************************************************************

CREATE TABLE USUARIO (
	id_usuario INT AUTO_INCREMENT NOT NULL,
	nombre VARCHAR(80) NOT NULL,
	fecha DATETIME DEFAULT (CURRENT_TIMESTAMP),
    PRIMARY KEY (id_usuario)
);


CREATE TABLE PERFIL (
	id_perfil INT AUTO_INCREMENT NOT NULL,
	descripcion VARCHAR(80) NOT NULL,
	fecha DATETIME DEFAULT (CURRENT_TIMESTAMP),
    PRIMARY KEY (id_perfil)
);


CREATE TABLE USUARIO_x_PERFIL (
	id_usuario INT NOT NULL,
	id_perfil INT NOT NULL,
	fecha DATETIME DEFAULT (CURRENT_TIMESTAMP),
    PRIMARY KEY (id_usuario, id_perfil)
);


--	*************************************************************************************************************************
--	=================================================	Tabla de log	=================================================
--	*************************************************************************************************************************

CREATE TABLE LOGS_STOCK (
	id_log_stock INT AUTO_INCREMENT NOT NULL,
	id_stock INT,
	id_producto	INT,
	tipo	VARCHAR(80),
	precio	DECIMAL(10,2),
	id_usuario INT,
    fecha DATETIME DEFAULT (CURRENT_TIMESTAMP),
    PRIMARY KEY (id_log_stock)
);

/*
CREATE TABLE LOGS_PRODUCTO (
	id_log_producto INT AUTO_INCREMENT NOT NULL,
	fecha	DATE,
	nombre VARCHAR(80)  NOT NULL,
	tipo  VARCHAR(20)  NOT NULL,
	anio INT,
    PRIMARY KEY (id_log_producto)
);
*/

--	*************************************************************************************************************************
--	====================================================	Creacion trigger	=============================================
--	*************************************************************************************************************************

DELIMITER $$
CREATE TRIGGER tr_Actualizar_Stock
	BEFORE INSERT ON DETALLE_FACTURA
	FOR EACH ROW
BEGIN
    UPDATE STOCK 
	SET cantidad = cantidad - NEW.Cantidad
    WHERE id_producto = NEW.id_producto;
END $$
DELIMITER ;

/*
DELIMITER $$
CREATE TRIGGER tr_Actualizar_Subtotal
	AFTER INSERT ON DETALLE_FACTURA
	FOR EACH ROW
BEGIN
    UPDATE DETALLE_FACTURA 
	SET sub_total = NEW.precio * NEW.Cantidad
    WHERE id_producto = NEW.id_producto;
END $$
DELIMITER ;
*/
--	CALL p_Inserta_Factura(5, '2025-11-03', 5, 5, 10, 3500);


DELIMITER $$
CREATE TRIGGER tr_Log_Stock_Nuevo
	AFTER INSERT ON STOCK
	FOR EACH ROW
BEGIN
    INSERT INTO LOGS_STOCK (id_stock, id_producto, tipo, precio, id_usuario) VALUES (
		NEW.id_stock, NEW.id_producto, 'INSERT', NEW.precio, NEW.id_usuario);

END $$
DELIMITER ;


DELIMITER $$
CREATE TRIGGER tr_Log_Stock_Actualiza
	AFTER UPDATE ON STOCK
	FOR EACH ROW
BEGIN
    INSERT INTO LOGS_STOCK (id_stock, id_producto, tipo, precio, id_usuario) VALUES (
		NEW.id_stock, NEW.id_producto, 'UPDATE despues INSERT del DETALLE_FACTURA', NEW.precio, NEW.id_usuario);
END $$
DELIMITER ;

--	*************************************************************************************************************************
--	====================================================	Insertar datos	=================================================
--	*************************************************************************************************************************

insert into USUARIO (nombre) values 
('Nadia Mihalache'),
('Dylan Guevara'),
('Bruno Urguiles'),
('Damian Fiscalini');


insert into PERFIL (descripcion) values 
('Analista'),
('Lider'),
('Consultor');


insert into USUARIO_x_PERFIL (id_usuario, id_perfil) values 
(1, 1),
(2, 2),
(3, 1),
(4, 3);


insert into CLIENTE (nombre, tipo_documento, numero_documento, direccion, tlf_celular, mail) values 
('Beau Marlowe', 'DNI', '091071491', 'Genderqueer', '091400020', 'bmarlowe1@yellowpages.com'),
('Alejoa Burhill', 'DNI', '063104972', 'Centro este', '065502608', 'aburhill2@cisco.com'),
('Faustine Corrado', 'LC', '103110046', 'Sur', '303072793', 'fcorrado3@businessweek.com'),
('Aguie Clark', 'LC', '021202337', 'Zona Norte', '053107633', 'aclark4@surveymonkey.com'),
('Stephanus Cogar', 'LC', '211170088', 'Ezeiza', '061106655', 'scogar5@state.tx.us'),
('Alric Gunthorp', 'DNI', '101100540', 'Canuelas', '031317380', 'agunthorp6@flickr.com'),
('Chadwick Grisley', 'LC', '011402008', 'Padua', '114917623', 'cgrisley7@amazon.com'),
('Reagan Gundry', 'LC', '051405324', 'San Pedro', '073909578', 'rgundry8@vkontakte.ru'),
('Alic Youle', 'LC', '081200586', 'San Justo', '103103354', 'ayoule9@thetimes.co.uk'),
('Timothy Holyland', 'LC', '021272626', 'Moreno', '054001712', 'tholylanda@woothemes.com'),
('Jami Harflete', 'DNI', '111101377', 'San Fernando', '043308620', 'jharfleteb@google.ca'),
('Ardyce Lovelace', 'DNI', '086518765', 'Tigre', '084201621', 'alovelacec@rediff.com'),
('Sascha Blunt', 'DNI', '122000247', 'San Telmo', '065301155', 'sbluntd@rambler.ru'),
('Daryl Dutnall', 'DNI', '081005794', 'Flores', '263190812', 'ddutnalle@dailymotion.com'),
('Farlee Emberson', 'LC', '321181271', 'Ituzango', '113014077', 'fembersonf@newsvine.com'),
('Janaye Mooreed', 'DNI', '061205475', 'San Pedro', '122105728', 'jmooreedg@wsj.com'),
('Steffen Ring', 'DNI', '073900739', 'San Telmo', '064101589', 'sringh@paypal.com'),
('Dennet Ewen', 'LC', '263184996', 'Padua', '074001048', 'deweni@e-recht24.de'),
('Emanuele Abramov', 'LC', '091212179', 'Ezeiza', '071924898', 'eabramovj@booking.com'),
('Willdon Rillett', 'DNI', '084202442', 'Canuelas', '082901596', 'wrillettk@dyndns.org');


insert into PRODUCTO (nombre, tipo, anio, descripcion, id_usuario) values
('Homemade Salsa', 'Food - Condiments', 1990, 'Fresh salsa made with tomatoes, onions, and cilantro.', 1),
('Wireless Induction Charger', 'Electronics', 1996, 'Qi-certified charger for fast wireless charging of smartphones.', 1),
('Dried Mango Slices', 'Food - Snacks', 1994, 'Sweet and chewy dried mango slices, perfect for snacking.', 1),
('Travel Pillow with Memory Foam', 'Travel', 1997, 'Ergonomically designed neck pillow for comfortable travel.', 1),
('Herbal Tea Sampler Box', 'Food', 2002, 'Assorted collection of herbal teas for relaxation and wellness.', 1),
('Window Bird Feeder', 'Outdoor', 1998, 'Suction cup bird feeder for close-up bird watching.', 2),
('Cat Tree with Scratching Posts', 'Pets', 1996, 'Multi-level cat tree for play and scratching.', 2),
('Electric Griddle', 'Kitchen', 2012, 'Large electric griddle for family meals.', 2),
('Portable Hammock with Stand', 'Outdoor', 1990, 'Lightweight hammock with a sturdy stand for relaxation anywhere.', 2),
('Collapsible Water Bottle', 'Fitness', 2002, 'Space-saving collapsible bottle for outdoor activities.', 2),
('Pineapple Coconut Bars', 'Food - Snacks', 2011, 'Refreshing dessert bars made with pineapple and coconut.', 2),
('Savory Oatmeal', 'Food - Breakfast', 1995, 'Oatmeal made with savory spices and vegetables.', 2),
('Peas (frozen)', 'Food - Frozen Foods', 2002, 'Frozen green peas, a great addition to meals.', 2),
('Savory Mushroom Risotto', 'Food - Gourmet Rice', 1990, 'Creamy risotto infused with wild mushrooms.', 1),
('Magnetic Phone Case', 'Accessories', 1996, 'Stylish case with magnetic closure for smartphones.', 1),
('Tea Infuser', 'Kitchen', 2009, 'Silicone tea infuser for brewing loose leaf tea.', 1),
('Face Mask Set', 'Health', 2012, 'Set of five reusable fabric face masks.', 1),
('Mini Projector', 'Electronics', 1999, 'Portable projector with 1080p resolution for movies.', 1),
('Peach Green Tea', 'Food - Beverages', 2006, 'Refreshing green tea infused with peach, perfect for a hot day.', 1),
('Ankle Boots', 'Clothing - Footwear', 1988, 'Stylish leather ankle boots with a block heel, perfect for fall styling.', 1);


/*
delete  FROM venta_vino.detalle_factura where id_detalle_factura between 1 and 20;
ALTER TABLE venta_vino.detalle_factura AUTO_INCREMENT = 1
*/

insert into STOCK (id_producto, cantidad, precio, dscto, id_usuario) values
(1, 200, 5500, NULL, 1),
(2, 120, 35500, 3, 1),
(3, 70, 1500, NULL, 1),
(4, 130, 9500, 5, 1),
(5, 220, 3500, 10, 1),
(6, 30, 18500, 6, 2),
(7, 50, 17500, 15, 2),
(8, 98, 19610, NULL, 1),
(9, 26, 13600, NULL, 2),
(10, 27, 16500, 5, 3),
(11, 34, 56100, 2, 1),
(12, 64, 96100, NULL, 1),
(13, 61, 45120, NULL, 3),
(15, 46, 5600, 8, 3),
(16, 96, 17100, 12, 3),
(17, 75, 13600, 16, 1),
(18, 36, 29600, NULL, 2),
(19, 76, 36100, 5, 2),
(19, 85, 15600, 3.2, 2),
(20, 21, 13600, NULL, 1);


insert into FACTURA (id_cliente, fecha, id_usuario) values
(1, '2025-09-25', 1), 
(2, '2025-09-30', 2),
(3, '2025-10-02', 2),
(4, '2025-10-07', 2),
(5, '2025-10-10', 1),
(6, '2025-10-13', 1),
(7, '2025-10-15', 1),
(8, '2025-10-20', 1),
(9, '2025-11-01', 1),
(10, '2025-11-03', 2);


insert into DETALLE_FACTURA (numero_factura, id_stock, id_producto, cantidad, precio, sub_total) values
(1, 2, 2, 5, 35500, (5 * 35500)),
(1, 5, 5, 4, 3500, (4 * 3500)),
(1, 6, 6, 6, 18500, (6 * 18500)),
(1, 7, 7, 8, 17500, (8 * 17500)),
(1, 3, 3, 4, 1500, (4* 1500)),
(2, 10, 10, 3, 16500, (3 * 16500)),
(2, 11, 11, 3, 56100, (3 * 56100)),
(2, 12, 12, 3, 96100, (3 * 96100)),
(3, 8, 8, 3, 19610, (3 * 19610)),
(4, 1, 1, 3, 5500, (3 * 5500)),
(4, 16, 16, 3, 17100, (3 * 17100)),
(5, 15, 15, 3, 5600, (3 * 5600)),
(6, 5, 5, 3, 3500, (3 * 3500)),
(7, 7, 7, 3, 17500, (3 * 17500)),
(8, 13, 13, 3, 45120, (3* 45120)),
(9, 4, 4, 3, 9500, (3 * 9500)),
(10, 9, 9, 3, 13600, (3 * 13600)),
(10, 5, 5, 3, 3500, (3 * 3500)),
(10, 6, 6, 3, 18500, (3 * 18500)),
(10, 4, 4, 3, 9500, (3 * 9500));


/*
UPDATE	DETALLE_FACTURA
SET		sub_total = (cantidad * precio)
WHERE	id_detalle_factura between 1 and 20;
*/
 




--	*************************************************************************************************************************
--	====================================================	Creacion vistas	=================================================
--	*************************************************************************************************************************

CREATE VIEW v_Stock_Producto
AS
	SELECT	
		S.id_stock,
		S.id_producto,
        P.nombre,
        P.tipo,
        P.anio,
        P.descripcion,
		S.cantidad,
		S.precio
	FROM	STOCK S
		INNER JOIN PRODUCTO P
			ON S.id_producto = P.id_producto;
 

--	SELECT * FROM v_Stock_Producto WHERE id_producto =1;



CREATE VIEW v_Cliente_Compraron
AS
	SELECT	
		F.id_cliente,
		F.numero_factura,
        C.nombre,
        C.numero_documento,
        C.mail
	FROM	FACTURA F
		INNER JOIN CLIENTE C
			ON F.id_cliente = C.id_cliente;


--	SELECT * FROM v_Cliente_Compraron WHERE	id_cliente =1;





CREATE VIEW v_Producto_Vendidos
AS
	SELECT	
		DF.id_producto,
        P.nombre,
        F.fecha,
		F.id_cliente
	FROM	FACTURA F
		INNER JOIN DETALLE_FACTURA DF
			ON F.numero_factura = DF.numero_factura
		INNER JOIN PRODUCTO P
			ON DF.id_producto = P.id_producto;


--	SELECT id_producto, nombre as Producto, COUNT(1) as cantidad FROM v_Producto_Vendidos GROUP BY id_producto, nombre ORDER BY 3 DESC;



--	*************************************************************************************************************************
--	====================================================	Creacion funciones	=============================================
--	*************************************************************************************************************************

DELIMITER $$
CREATE FUNCTION f_Producto_Descuento (p_ID_PRODUCTO INT)
	RETURNS INT
    DETERMINISTIC
BEGIN
	DECLARE v_dscto INT;
    
	SELECT	S.dscto
	INTO	v_dscto
	FROM	STOCK S
		INNER JOIN PRODUCTO P
			ON DF.id_producto = P.id_producto
	WHERE	S.id_producto = p_ID_PRODUCTO;
    
    RETURN v_dscto;
END $$
DELIMITER;



DELIMITER $$
CREATE FUNCTION f_Nombre_Producto (p_ID_PRODUCTO INT)
	RETURNS VARCHAR(80)
    DETERMINISTIC
BEGIN
	DECLARE v_nombre VARCHAR(80);
    
	SELECT	P.nombre
	INTO	v_nombre
	FROM	PRODUCTO P
	WHERE	P.id_producto = p_ID_PRODUCTO;
    
    RETURN v_nombre;
END $$
DELIMITER;

/* SELECT f_Nombre_Producto (1)   */




DELIMITER $$ 
CREATE FUNCTION f_Stock_Producto (p_ID_PRODUCTO INT)
	RETURNS int
    DETERMINISTIC
BEGIN
	DECLARE v_cantidad INT;
    
	SELECT	S.cantidad
	INTO	v_cantidad
	FROM	STOCK S
	WHERE	S.id_producto = p_ID_PRODUCTO;
    
    RETURN v_cantidad;
END $$ 
DELIMITER;

-- SELECT f_Stock_Producto (1)



--	*************************************************************************************************************************
--	==================================================	Creacion procedimientos	=============================================
--	*************************************************************************************************************************

DELIMITER $$
CREATE PROCEDURE p_Factura_Por_Cliente (IN P_id_cliente INT)
BEGIN
	SELECT	
		F.numero_factura,
		F.fecha,
        DF.id_producto,
		F_NOMBRE_PRODUCTO(DF.id_producto) as nombre,
		P.descripcion,
		DF.cantidad,
		DF.precio,
		DF.sub_total
	FROM	FACTURA F
		INNER JOIN DETALLE_FACTURA DF
			ON F.numero_factura = DF.numero_factura
		INNER JOIN PRODUCTO P
			ON DF.id_producto = P.id_producto
	WHERE	F.id_cliente = P_id_cliente;
END $$
DELIMITER;

--	CALL p_Factura_Por_Cliente(1);




DELIMITER $$
CREATE PROCEDURE p_Cliente (IN P_id_cliente INT)
BEGIN
	SELECT	
		id_cliente,
		nombre,
		tipo_documento,
		numero_documento,
		direccion,
		tlf_celular,
		mail
	FROM	CLIENTE C
	WHERE	C.id_cliente = P_id_cliente;
END $$
DELIMITER;

--	CALL p_Cliente(1);




DELIMITER $$
CREATE PROCEDURE p_Inserta_Factura (
    IN p_id_cliente INT,
    IN p_fecha DATE,
    IN p_id_stock INT,
    IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_id_usuario INT
)
BEGIN
	DECLARE numero_factura INT;
    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_cantidad INT;
    
	--	obtener los valores de la vista
    SELECT	precio, cantidad
	INTO	v_precio, v_cantidad
    FROM	v_Stock_Producto 
    WHERE	id_producto = p_id_producto;

    --	evaluamos si hay suficiente stock de ese producto
    IF v_cantidad >= p_cantidad THEN
    
		INSERT INTO FACTURA (id_cliente, fecha, id_usuario) 
		VALUES (p_id_cliente, p_fecha, p_id_usuario);
		
		SET numero_factura = LAST_INSERT_ID();
    
		INSERT INTO DETALLE_FACTURA (numero_factura, id_stock, id_producto, cantidad, precio, sub_total) 
		VALUES (numero_factura, p_id_stock, p_id_producto, p_cantidad, v_precio, (p_cantidad * v_precio));
    END IF;
END $$
DELIMITER ;




DELIMITER $$
CREATE PROCEDURE p_Inserta_Stock (
	IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_precio DECIMAL(10,2),
    IN p_dscto DECIMAL(5,2),
    IN p_id_usuario INT
)
BEGIN
	INSERT INTO STOCK (id_producto, cantidad, precio, dscto, id_usuario) 
    VALUES (p_id_producto, p_cantidad, p_precio, p_dscto, p_id_usuario);
END $$
DELIMITER ;
