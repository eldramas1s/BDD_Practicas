-- Reservar1 (Almería)
CREATE TABLE Reservar1 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar1 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar1 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar1 NOT NULL,

  CONSTRAINT pk_reservar1 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar1 FOREIGN KEY (id_hotel) REFERENCES Hotel1(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar1 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar2 (Cádiz)
CREATE TABLE Reservar2 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar2 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar2 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar2 NOT NULL,

  CONSTRAINT pk_reservar2 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar2 FOREIGN KEY (id_hotel) REFERENCES Hotel2(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar2 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar3 (Córdoba)
CREATE TABLE Reservar3 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar3 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar3 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar3 NOT NULL,

  CONSTRAINT pk_reservar3 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar3 FOREIGN KEY (id_hotel) REFERENCES Hotel3(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar3 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar4 (Huelva)
CREATE TABLE Reservar4 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar4 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar4 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar4 NOT NULL,

  CONSTRAINT pk_reservar4 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar4 FOREIGN KEY (id_hotel) REFERENCES Hotel4(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar4 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar5 (Jaén)
CREATE TABLE Reservar5 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar5 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar5 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar5 NOT NULL,

  CONSTRAINT pk_reservar5 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar5 FOREIGN KEY (id_hotel) REFERENCES Hotel5(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar5 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar6 (Sevilla)
CREATE TABLE Reservar6 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar6 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar6 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar6 NOT NULL,

  CONSTRAINT pk_reservar6 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar6 FOREIGN KEY (id_hotel) REFERENCES Hotel6(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar6 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar7 (Málaga)
CREATE TABLE Reservar7 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar7 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar7 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar7 NOT NULL,

  CONSTRAINT pk_reservar7 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar7 FOREIGN KEY (id_hotel) REFERENCES Hotel7(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar7 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- Reservar8 (Granada)
CREATE TABLE Reservar8 (
  id_cliente       NUMBER,
  id_hotel         NUMBER,
  fecha_entrada    DATE,
  fecha_salida     DATE          CONSTRAINT nn_fecha_salida_reservar8 NOT NULL,
  precio_por_noche DECIMAL(9, 2) CONSTRAINT nn_precio_por_noche_reservar8 NOT NULL,
  tipo_hab         VARCHAR2(255) CONSTRAINT nn_tipo_hab_reservar8 NOT NULL,

  CONSTRAINT pk_reservar8 PRIMARY KEY (id_cliente, id_hotel, fecha_entrada),
  CONSTRAINT fk_id_hotel_reservar8 FOREIGN KEY (id_hotel) REFERENCES Hotel8(id_hotel),
  CONSTRAINT ck_tipo_hab_reservar8 CHECK (tipo_hab IN ('sencilla', 'doble'))
);

-- TODO: Añadir las claves foraneas una vez se tiene la asignacion de fragmentos