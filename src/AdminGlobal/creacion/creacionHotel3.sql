-- =========================================================================
-- CREACIÓN DE TABLAS Y CLAVES AJENAS PARA: hotel3
-- Fecha: vie 25 dic 2026 17:35:20 CET
-- =========================================================================

-- >>> CREATE TABLE Articulo (desde ../src/Articulo/creacion.sql)
CREATE TABLE Articulo (
  id_articulo NUMBER,
  nombre varchar(255) CONSTRAINT nn_nombre_articulo NOT NULL,
  tipo varchar(255) CONSTRAINT nn_tipo_articulo NOT NULL,
  
  CONSTRAINT pk_id_articulo PRIMARY KEY(id_articulo),
  CONSTRAINT ck_tipo_articulo CHECK(tipo IN ('A','B','C','D'))
);

-- >>> CREATE TABLE Proveedor2 (desde ../src/Proveedor/creacion.sql)
CREATE TABLE Proveedor2 (
  id_proveedor NUMBER,
  nombre       VARCHAR2(255) CONSTRAINT nn_nombre_proveedor1 NOT NULL,
  ciudad       VARCHAR2(255) CONSTRAINT nn_ciudad_proveedor1 NOT NULL,

  CONSTRAINT pk_id_proveedor1 PRIMARY KEY (id_proveedor),
  CONSTRAINT ck_ciudad_proveedor1 CHECK (ciudad = 'Sevilla')
);

-- >>> CREATE TABLE Producir2 (desde ../src/Producir/creacion.sql)
CREATE TABLE Producir2 (
  id_proveedor NUMBER,
  id_articulo  NUMBER,

  CONSTRAINT pk_producir2 PRIMARY KEY (id_proveedor, id_articulo),
  CONSTRAINT fk_id_proveedor_producir2 FOREIGN KEY (id_proveedor) REFERENCES Proveedor2(id_proveedor),
  CONSTRAINT fk_id_articulo_producir2  FOREIGN KEY (id_articulo)  REFERENCES Articulo(id_articulo)
);

-- >>> CREATE TABLE Hotel3 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel3 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel3_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel3_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel3_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel3_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel3_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel3 NOT NULL,
  CONSTRAINT pk_hotel3 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel3_provincia CHECK (provincia = 'Córdoba'),
  CONSTRAINT ck_hotel3_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel3_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel3_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director3 UNIQUE (id_director)
);

-- >>> CREATE TABLE Hotel6 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel6 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel6_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel6_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel6_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel6_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel6_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel6 NOT NULL,
  CONSTRAINT pk_hotel6 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel6_provincia CHECK (provincia = 'Sevilla'),
  CONSTRAINT ck_hotel6_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel6_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel6_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director6 UNIQUE (id_director)
);

-- >>> CREATE TABLE Trabajar3 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar3 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar3 NOT NULL,

  CONSTRAINT pk_trabajar3 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar3 FOREIGN KEY (id_hotel) REFERENCES Hotel3(id_hotel),
  CONSTRAINT ck_salario_trabajar3 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Trabajar6 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar6 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar6 NOT NULL,

  CONSTRAINT pk_trabajar6 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar6 FOREIGN KEY (id_hotel) REFERENCES Hotel6(id_hotel),
  CONSTRAINT ck_salario_trabajar6 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Empleado3 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado3 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado3 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado3 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi3 NOT NULL,

  CONSTRAINT pk_id_empleado3 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Empleado6 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado6 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado6 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado6 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi6 NOT NULL,

  CONSTRAINT pk_id_empleado6 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Reservar3 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Reservar6 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Suministrar3 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar3 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum3 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum3 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum3 NOT NULL,

  CONSTRAINT pk_suministrar3 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum3 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir2(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum3 FOREIGN KEY (id_hotel) REFERENCES Hotel3(id_hotel)
);

-- >>> CREATE TABLE Suministrar6 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar6 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum6 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum6 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum6 NOT NULL,

  CONSTRAINT pk_suministrar6 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum6 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir2(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum6 FOREIGN KEY (id_hotel) REFERENCES Hotel6(id_hotel)
);


-- =========================================================================
-- CLAVES AJENAS / ALTER TABLE
-- =========================================================================
-- >>> ALTER TABLE Hotel3 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel3 ADD CONSTRAINT fk_id_director3 FOREIGN KEY (id_director) REFERENCES Empleado3(id_empleado);

-- >>> ALTER TABLE Hotel6 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel6 ADD CONSTRAINT fk_id_director6 FOREIGN KEY (id_director) REFERENCES Empleado6(id_empleado);

-- >>> ALTER TABLE Trabajar3 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar3 ADD CONSTRAINT fk_id_empleado_trabajar3 FOREIGN KEY (id_empleado) REFERENCES Empleado3(id_empleado);

-- >>> ALTER TABLE Trabajar6 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar6 ADD CONSTRAINT fk_id_empleado_trabajar6 FOREIGN KEY (id_empleado) REFERENCES Empleado6(id_empleado);

-- >>> ALTER TABLE Reservar3 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar3 ADD CONSTRAINT fk_id_cliente_reservar3 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

-- >>> ALTER TABLE Reservar6 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar6 ADD CONSTRAINT fk_id_cliente_reservar6 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

