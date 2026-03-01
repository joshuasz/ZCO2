--Creación de tabla Usuarios
CREATE TABLE Usuarios (
   user_id VARCHAR2(9) NOT NUll,
   userNombre VARCHAR2(50) NOT NUll,
   userApellido VARCHAR2(50) NOT NUll,
   userPassword VARCHAR2(25) NOT NUll,
   fechaVencimiento DATE NOT NUll,
   fechaCreacion DATE NOT NUll,
   userEstado NUMBER(1) NOT NUll,
   CONSTRAINT pk_userID PRIMARY KEY (user_id),
   CONSTRAINT probarbool_ischk CHECK (userEstado IN (1,0))---Constraint de lógica binaria, 1 para activo, 0 para inactivo
);

-- Insertar datos en la tabla Usuarios
INSERT INTO Usuarios (user_id, userNombre, userApellido, userPassword, fechaVencimiento, fechaCreacion, userEstado) VALUES ('USR001', 'Juan', 'Pérez', 'password123', TO_DATE('2024-04-22', 'YYYY-MM-DD'), TO_DATE('2023-05-25', 'YYYY-MM-DD'), 1);
INSERT INTO Usuarios (user_id, userNombre, userApellido, userPassword, fechaVencimiento, fechaCreacion, userEstado) VALUES ('USR002', 'Carlos', 'Acevedo', 'password456', TO_DATE('2024-04-22', 'YYYY-MM-DD'), TO_DATE('2023-04-28', 'YYYY-MM-DD'), 0);


--Creación de tabla de tipo de emisiones
CREATE TABLE emisiones_tipo (
    tipo_id VARCHAR2(6) NOT NUll,
    tipo_descripcion VARCHAR2(50) NOT NUll,
    factor_emision NUMBER NOT NUll,
    CONSTRAINT pk_tipo_emisiones PRIMARY KEY (tipo_id)
);

-- Insertar datos en la tabla emisiones_tipo
INSERT INTO emisiones_tipo (tipo_id, tipo_descripcion, factor_emision) VALUES ('ET001', 'R-407C', 1.774);
INSERT INTO emisiones_tipo (tipo_id, tipo_descripcion, factor_emision) VALUES ('ET002', 'R-22', 1.810);

--Creación de tabla de tipos de combustibles
CREATE TABLE combustibles_tipo (
    tipo_id VARCHAR2(6) NOT NUll,
    tipo_descripcion VARCHAR2(50) NOT NUll,
    factor_emision NUMBER NOT NUll,
    CONSTRAINT pk_tipo_combustibles PRIMARY KEY (tipo_id)
);

-- Insertar datos en la tabla combustibles_tipo
INSERT INTO combustibles_tipo (tipo_id, tipo_descripcion, factor_emision) VALUES ('CT001', 'Gasolina', 0.02211);
INSERT INTO combustibles_tipo (tipo_id, tipo_descripcion, factor_emision) VALUES ('CT002', 'Diésel', 0.02442);
INSERT INTO combustibles_tipo (tipo_id, tipo_descripcion, factor_emision) VALUES ('CT003', 'fuelóleo', 0.02769);

--Creación de tabla de máquinas emisoras por medio de combustibles
CREATE TABLE emisores_Combustible(
emisorcomb_id VARCHAR2(6) NOT NUll,
emisorcomb_descripcion VARCHAR2(50) NOT NUll,
CONSTRAINT pk_emisor_combustibles PRIMARY KEY (emisorcomb_id)
);

-- Insertar datos en la tabla emisores_Combustible
INSERT INTO emisores_Combustible (emisorcomb_id, emisorcomb_descripcion) VALUES ('EMI001','Auto');
INSERT INTO emisores_Combustible (emisorcomb_id, emisorcomb_descripcion) VALUES ('EMI002','Buseta');
INSERT INTO emisores_Combustible (emisorcomb_id, emisorcomb_descripcion) VALUES ('EMI003','Moto');
INSERT INTO emisores_Combustible (emisorcomb_id, emisorcomb_descripcion) VALUES ('EMI004','Camion');

--Creación de tabla de dispositivos emisores de gases
CREATE TABLE emisores_GasEmision(
emisorGas_id VARCHAR2(6) NOT NUll,
emisorGas_descripcion VARCHAR2(50) NOT NUll,
CONSTRAINT pk_emisor_gases PRIMARY KEY (emisorGas_id)
);

-- Insertar datos en la tabla emisores_GasEmision
INSERT INTO emisores_GasEmision (emisorGas_id, emisorGas_descripcion) VALUES ('GAS001','Aire Acondicionado');
INSERT INTO emisores_GasEmision (emisorGas_id, emisorGas_descripcion) VALUES ('GAS002','Refrigeradora');
INSERT INTO emisores_GasEmision (emisorGas_id, emisorGas_descripcion) VALUES ('GAS003','Congelador');

--Creación de tabla de consumo de combustibles
CREATE TABLE consumo_Combustibles (
   combustibles_id VARCHAR2(6) NOT NUll,
   combustiblesCantidad NUMBER NOT NUll,
   combustibles_Tipo_id VARCHAR2(6) NOT NUll,
   fechaConsumo DATE NOT NUll,
   combustiblesEmisor VARCHAR2(50) NOT NUll,
   CONSTRAINT pk_combustiblesID PRIMARY KEY (combustibles_id),
   CONSTRAINT fk_combustibles_tipoID FOREIGN KEY (combustibles_Tipo_id) REFERENCES combustibles_tipo (tipo_id), -- FK para recibir el ID del tipo de combustible
   CONSTRAINT fk_emisorcombustibles FOREIGN KEY (combustiblesEmisor) REFERENCES emisores_Combustible (emisorcomb_id),-- FK para recibir el tipo de vehículo o máquina que produjo la emisión
   CONSTRAINT cantidadcombustibles_ischk CHECK (combustiblesCantidad > 0 and combustiblesCantidad < 1500) --Constraint para evitar inserts de ciertos numeros
);

-- Insertar datos en la tabla consumo_Combustibles
INSERT INTO consumo_Combustibles (combustibles_id, combustiblesCantidad, combustibles_Tipo_id, fechaConsumo, combustiblesEmisor) VALUES ('CMB001', 100, 'CT001', TO_DATE('2023-04-01', 'YYYY-MM-DD'), 'EMI002');
INSERT INTO consumo_Combustibles (combustibles_id, combustiblesCantidad, combustibles_Tipo_id, fechaConsumo, combustiblesEmisor) VALUES ('CMB002', 150, 'CT002', TO_DATE('2023-04-05', 'YYYY-MM-DD'), 'EMI001');
INSERT INTO consumo_Combustibles (combustibles_id, combustiblesCantidad, combustibles_Tipo_id, fechaConsumo, combustiblesEmisor) VALUES ('CMB003', 250, 'CT002', TO_DATE('2023-05-05', 'YYYY-MM-DD'), 'EMI004');

--Creación de tabla de emisiones directas de gases
CREATE TABLE emisionesDirectas (
    emisiones_id VARCHAR2(6) NOT NUll,
    emisionesCantidad NUMBER NOT NUll,
    emisiones_Tipo_id VARCHAR2(6) NOT NUll,
    fechaEmision DATE NOT NUll,
    emisionesEmisor VARCHAR2(50) NOT NUll,
    CONSTRAINT pk_emisionesID PRIMARY KEY (emisiones_id),
    CONSTRAINT fk_emisiones_tipoID FOREIGN KEY (emisiones_Tipo_id) REFERENCES emisiones_tipo (tipo_id), --FK para recibir el ID del tipo de gas siendo emitido
    CONSTRAINT fk_emisiones_Emisor FOREIGN KEY (emisionesEmisor) REFERENCES emisores_GasEmision(emisorGas_id),--Fk para recibir el dispositivo que produce la emisión
    CONSTRAINT cantidadgases_ischk CHECK (emisionesCantidad > 0 and emisionesCantidad < 1500) --Constraint para evitar inserts de ciertos numeros
);

-- Insertar datos en la tabla emisionesDirectas
INSERT INTO emisionesDirectas (emisiones_id, emisionesCantidad, emisiones_Tipo_id, fechaEmision, emisionesEmisor) VALUES ('EMD001', 1000, 'ET001', TO_DATE('2023-04-10', 'YYYY-MM-DD'), 'GAS002');
INSERT INTO emisionesDirectas (emisiones_id, emisionesCantidad, emisiones_Tipo_id, fechaEmision, emisionesEmisor) VALUES ('EMD002', 500, 'ET002', TO_DATE('2023-04-12', 'YYYY-MM-DD'), 'GAS001');
INSERT INTO emisionesDirectas (emisiones_id, emisionesCantidad, emisiones_Tipo_id, fechaEmision, emisionesEmisor) VALUES ('EMD003', 500, 'ET002', TO_DATE('2023-04-12', 'YYYY-MM-DD'), 'GAS003');

--Creación de tabla de consulta de huella de carbono
CREATE TABLE huellaCarbono (
    registro_id VARCHAR2(6) NOT NUll,
    categoria_id VARCHAR2(50) NOT NUll,
    emisionTotal NUMBER(10) NOT NUll,
    user_id VARCHAR2(9) NOT NUll,
    combustibles_emisiones VARCHAR2(6) NOT NUll,
    emisiones_directas VARCHAR2(6) NOT NUll,
    CONSTRAINT pk_registro_huellaID PRIMARY KEY (registro_id),
    CONSTRAINT fk_combustibles FOREIGN KEY (combustibles_emisiones) REFERENCES consumo_Combustibles (combustibles_id),--FK para unir la tabla de huella con la información de la tabla de consumo de combustibles
    CONSTRAINT fk_gases FOREIGN KEY (emisiones_directas) REFERENCES emisionesDirectas (emisiones_id),--FK para unir la tabla de huella con la información de la tabla de emisiones directas
    CONSTRAINT fk_huella_userID FOREIGN KEY (user_id) REFERENCES Usuarios (user_id),--Fk para referenciar la tabla de Usarios para que puedan hacer consultas
    CONSTRAINT cantidadhuella_ischk CHECK (emisionTotal > 0)--Constraint para evitar el ingreso de ciertos numeros
);

-- Insertar datos en la tabla huellaCarbono
INSERT INTO huellaCarbono (registro_id, categoria_id, emisionTotal, user_id, combustibles_emisiones, emisiones_directas) VALUES ('HC001', 'Alcance 1', 1100, 'USR001', 'CMB001', 'EMD001');
INSERT INTO huellaCarbono (registro_id, categoria_id, emisionTotal, user_id, combustibles_emisiones, emisiones_directas) VALUES ('HC002', 'Alcance 1', 650, 'USR001', 'CMB002', 'EMD002');

--JOINS--

--JOIN entre los tipos de combustible y el consumo que provoca el mismo
SELECT COMBUSTIBLES_TIPO.tipo_id, COMBUSTIBLES_TIPO.tipo_descripcion, COMBUSTIBLES_TIPO.FACTOR_EMISION, CONSUMO_COMBUSTIBLES.FECHACONSUMO, CONSUMO_COMBUSTIBLES.COMBUSTIBLESCANTIDAD
FROM COMBUSTIBLES_TIPO
INNER JOIN CONSUMO_COMBUSTIBLES
ON COMBUSTIBLES_tipo.tipo_id = consumo_combustibles.COMBUSTIBLES_TIPO_ID;

--JOIN entre los tipos de gases que producen emisiones y cuanto emiten
SELECT emisiones_tipo.tipo_id, emisiones_tipo.tipo_descripcion, emisiones_tipo.FACTOR_EMISION, emisionesDirectas.FECHAEMISION,  emisionesDirectas.emisionesCantidad
FROM emisiones_tipo
INNER JOIN emisionesDirectas
ON emisiones_tipo.tipo_id = emisionesDirectas.Emisiones_tipo_id;

--JOIN entre los emisores que utilizan combustible, y cuando emitieron.
SELECT EMISORES_COMBUSTIBLE.EMISORCOMB_ID, EMISORES_COMBUSTIBLE.EMISORCOMB_DESCRIPCION, CONSUMO_COMBUSTIBLES.FECHACONSUMO, CONSUMO_COMBUSTIBLES.COMBUSTIBLESCANTIDAD, 
CONSUMO_COMBUSTIBLES.COMBUSTIBLES_TIPO_ID
FROM EMISORES_COMBUSTIBLE
INNER JOIN CONSUMO_COMBUSTIBLES
ON EMISORES_COMBUSTIBLE.EMISORCOMB_ID = CONSUMO_COMBUSTIBLES.COMBUSTIBLESEMISOR;

--CONSULTAS GENERALES
SELECT * FROM huellaCarbono;

SELECT * FROM emisionesDirectas;

SELECT * FROM CONSUMO_COMBUSTIBLES;

SELECT * FROM EMISORES_COMBUSTIBLE;

SELECT * FROM emisores_GasEmision;

SELECT * FROM emisiones_tipo;

SELECT * FROM combustibles_tipo;

SELECT * FROM Usuarios;

--Eliminación de datos
DELETE FROM huellaCarbono;

DELETE FROM emisionesDirectas;

DELETE FROM CONSUMO_COMBUSTIBLES;

DELETE FROM EMISORES_COMBUSTIBLE;

DELETE FROM emisores_GasEmision;

DELETE FROM emisiones_tipo;

DELETE FROM combustibles_tipo;

DELETE FROM Usuarios;

--Eliminar Tablas
DROP TABLE huellaCarbono;

DROP TABLE emisionesDirectas;

DROP TABLE CONSUMO_COMBUSTIBLES;

DROP TABLE EMISORES_COMBUSTIBLE;

DROP TABLE emisores_GasEmision;

DROP TABLE emisiones_tipo;

DROP TABLE combustibles_tipo;

DROP TABLE Usuarios;