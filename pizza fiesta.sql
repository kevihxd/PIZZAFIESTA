CREATE DATABASE PIZZAFIESTA;
USE PIZZAFIESTA;

CREATE TABLE gestionclientes ( 
ID_CLIENTE INT PRIMARY KEY,
NOMBRE VARCHAR(100) NOT NULL,
CONTACTO VARCHAR(100)NOT NULL UNIQUE,
DIRECCION VARCHAR (100)NOT NULL

);

CREATE TABLE gestionproductos (
ID_INVENTARIO INT PRIMARY KEY,
id_tamanopizza INT NOT NULL, 
id_bebida INT NOT NULL,
id_combo INT NOT NULL, 
id_ingrediente INT NOT NULL,
FOREIGN KEY (id_tamanopizza) REFERENCES TIPO_PIZZA(id_tamanopizza),
FOREIGN KEY (id_bebida) REFERENCES TIPO_BEBIDA(id_bebida),
FOREIGN KEY (id_combo) REFERENCES TIPO_COMBO(id_combo),
FOREIGN KEY (id_ingredientes) REFERENCES pizza_ingredientes(id_ingredientes)
);

CREATE TABLE TIPO_PIZZA(
  id_tamanopizza INT AUTO_INCREMENT PRIMARY KEY,    
  id_producto INT NOT NULL,                    
  TIPO_PIZZA ENUM('PEQUEÑA','MEDIANA','GRANDE') NOT NULL
);

CREATE TABLE TIPO_BEBIDA(
  id_bebida INT AUTO_INCREMENT PRIMARY KEY,    
  id_productobebida INT NOT NULL,                   
  TIPO_BEBIDA ENUM('MRTEA','AGUA','GASEOSA') NOT NULL
);

CREATE TABLE pizza_ingredientes (
  id INT AUTO_INCREMENT PRIMARY KEY,            
  id_producto INT NOT NULL,                     
  id_ingrediente INT NOT NULL,                  
  cantidad_por_unidad DECIMAL(10,3) NOT NULL,
  TIPO_INGREDIENTES ENUM('POLLO','CARNE','QUESO') NOT NULL
  );
  
  CREATE TABLE COMBO (
  id_combo INT AUTO_INCREMENT PRIMARY KEY,    
  id_productocombo INT NOT NULL,                   
  TIPO_COMBO ENUM('PARA1','PARA2','PARA3','PARA4') NOT NULL
  
);
  
  
  CREATE TABLE detalle_pedido(
ID_PEDIDO INT PRIMARY KEY AUTO_INCREMENT,
id_tamanopizza INT NOT NULL, 
id_bebida INT NOT NULL,
id_combo INT NOT NULL, 
id_ingrediente INT NOT NULL,
ID_CLIENTE INT NOT NULL,
COSTO DECIMAL (10,3) NOT NULL,
FOREIGN KEY (id_tamanopizza) REFERENCES TIPO_PIZZA(id_tamanopizza),
FOREIGN KEY (id_bebida) REFERENCES TIPO_BEBIDA(id_bebida),
FOREIGN KEY (id_combo) REFERENCES TIPO_COMBO(id_combo),
FOREIGN KEY (id_ingrediente) REFERENCES pizza_ingredientes(id_ingrediente),
FOREIGN KEY (ID_CLIENTE) REFERENCES gestionclientes (ID_CLIENTE)

);

CREATE TABLE gestionpedido (

numero_pedido INT PRIMARY KEY AUTO_INCREMENT, 
ID_PEDIDO INT NOT NULL, 
ID_CLIENTE INT NOT NULL,
estado_pedido VARCHAR (50) NOT NULL,
estado_pago VARCHAR (50) NOT NULL,
FOREIGN KEY (ID_CLIENTE) REFERENCES gestionclientes (ID_CLIENTE),
FOREIGN KEY (ID_PEDIDO) REFERENCES detalle_pedido (ID_PEDIDO)

);

CREATE TABLE PAGOSYRECOGIDA (
REFERENCIA_PAGO INT PRIMARY KEY AUTO_INCREMENT,
METODO_PAGO VARCHAR (50) NOT NULL,
COSTO DECIMAL (10,3) NOT NULL,
HORA_RECOGIDA DATETIME NOT NULL

);


INSERT INTO gestionclientes (nombre, contacto, direccion) VALUES ('Luis Torres','3132220444','Calle 20 #7-10');
INSERT INTO gestionproductos (id_tamanopizza,id_bebida ,id_combo ,id_ingrediente) VALUES ('grande','gaseosa','para2','pollo');








