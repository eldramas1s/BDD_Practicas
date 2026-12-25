-- =========================================================================
-- CREACIÓN DE TABLAS Y CLAVES AJENAS PARA: hotel2
-- Fecha: vie 25 dic 2026 17:35:16 CET
-- =========================================================================

-- >>> CREATE TABLE Articulo (desde ../src/Articulo/creacion.sql)
CREATE TABLE Articulo (
  id_articulo NUMBER,
  nombre varchar(255) CONSTRAINT nn_nombre_articulo NOT NULL,
  tipo varchar(255) CONSTRAINT nn_tipo_articulo NOT NULL,
  
  CONSTRAINT pk_id_articulo PRIMARY KEY(id_articulo),
  CONSTRAINT ck_tipo_articulo CHECK(tipo IN ('A','B','C','D'))
);

-- >>> CREATE TABLE Proveedor1 (desde ../src/Proveedor/creacion.sql)
CREATE TABLE Proveedor1 (
  id_proveedor NUMBER,
  nombre       VARCHAR2(255) CONSTRAINT nn_nombre_proveedor1 NOT NULL,
  ciudad       VARCHAR2(255) CONSTRAINT nn_ciudad_proveedor1 NOT NULL,

  CONSTRAINT pk_id_proveedor1 PRIMARY KEY (id_proveedor),
  CONSTRAINT ck_ciudad_proveedor1 CHECK (ciudad = 'Granada')
);

-- >>> CREATE TABLE Producir1 (desde ../src/Producir/creacion.sql)
CREATE TABLE Producir1 (
  id_proveedor NUMBER,
  id_articulo  NUMBER,

  CONSTRAINT pk_producir1 PRIMARY KEY (id_proveedor, id_articulo),
  CONSTRAINT fk_id_proveedor_producir1 FOREIGN KEY (id_proveedor) REFERENCES Proveedor1(id_proveedor),
  CONSTRAINT fk_id_articulo_producir1  FOREIGN KEY (id_articulo)  REFERENCES Articulo(id_articulo)
);

-- >>> CREATE TABLE Hotel1 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel1 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel1_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel1_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel1_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel1_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel1_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel1 NOT NULL,
  CONSTRAINT pk_hotel1 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel1_provincia CHECK (provincia = 'Almería'),
  CONSTRAINT ck_hotel1_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel1_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel1_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director1 UNIQUE (id_director)
);

-- >>> CREATE TABLE Hotel7 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel7 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel7_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel7_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel7_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel7_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel7_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel7 NOT NULL,
  CONSTRAINT pk_hotel7 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel7_provincia CHECK (provincia = 'Málaga'),
  CONSTRAINT ck_hotel7_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel7_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel7_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director7 UNIQUE (id_director)
);

-- >>> CREATE TABLE Trabajar1 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar1 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar1 NOT NULL,

  CONSTRAINT pk_trabajar1 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar1 FOREIGN KEY (id_hotel) REFERENCES Hotel1(id_hotel),
  CONSTRAINT ck_salario_trabajar1 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Trabajar7 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar7 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar7 NOT NULL,

  CONSTRAINT pk_trabajar7 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar7 FOREIGN KEY (id_hotel) REFERENCES Hotel7(id_hotel),
  CONSTRAINT ck_salario_trabajar7 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Empleado1 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado1 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado1 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado1 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi1 NOT NULL,

  CONSTRAINT pk_id_empleado1 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Empleado7 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado7 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado7 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado7 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi7 NOT NULL,

  CONSTRAINT pk_id_empleado7 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Reservar1 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Reservar7 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Suministrar1 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar1 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum1 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum1 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum1 NOT NULL,

  CONSTRAINT pk_suministrar1 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum1 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir1(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum1 FOREIGN KEY (id_hotel) REFERENCES Hotel1(id_hotel)
);

-- >>> CREATE TABLE Suministrar7 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar7 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum7 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum7 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum7 NOT NULL,

  CONSTRAINT pk_suministrar7 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum7 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir1(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum7 FOREIGN KEY (id_hotel) REFERENCES Hotel7(id_hotel)
);


-- =========================================================================
-- CLAVES AJENAS / ALTER TABLE
-- =========================================================================
-- >>> ALTER TABLE Hotel1 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel1 ADD CONSTRAINT fk_id_director1 FOREIGN KEY (id_director) REFERENCES Empleado1(id_empleado);

-- >>> ALTER TABLE Hotel7 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel7 ADD CONSTRAINT fk_id_director7 FOREIGN KEY (id_director) REFERENCES Empleado7(id_empleado);

-- >>> ALTER TABLE Trabajar1 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar1 ADD CONSTRAINT fk_id_empleado_trabajar1 FOREIGN KEY (id_empleado) REFERENCES Empleado1(id_empleado);

-- >>> ALTER TABLE Trabajar7 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar7 ADD CONSTRAINT fk_id_empleado_trabajar7 FOREIGN KEY (id_empleado) REFERENCES Empleado7(id_empleado);

-- >>> ALTER TABLE Reservar1 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar1 ADD CONSTRAINT fk_id_cliente_reservar1 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

-- >>> ALTER TABLE Reservar7 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar7 ADD CONSTRAINT fk_id_cliente_reservar7 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

