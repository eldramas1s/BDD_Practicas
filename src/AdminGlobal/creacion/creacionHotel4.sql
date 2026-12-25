-- =========================================================================
-- CREACIÓN DE TABLAS Y CLAVES AJENAS PARA: hotel4
-- Fecha: vie 25 dic 2026 17:35:24 CET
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

-- >>> CREATE TABLE Hotel2 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel2 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel2_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel2_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel2_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel2_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel2_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel2 NOT NULL,
  CONSTRAINT pk_hotel2 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel2_provincia CHECK (provincia = 'Cádiz'),
  CONSTRAINT ck_hotel2_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel2_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel2_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director2 UNIQUE (id_director)
);

-- >>> CREATE TABLE Hotel4 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel4 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel4_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel4_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel4_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel4_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel4_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel4 NOT NULL,
  CONSTRAINT pk_hotel4 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel4_provincia CHECK (provincia = 'Huelva'),
  CONSTRAINT ck_hotel4_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel4_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel4_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director4 UNIQUE (id_director)
);

-- >>> CREATE TABLE Trabajar2 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar2 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar2 NOT NULL,

  CONSTRAINT pk_trabajar2 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar2 FOREIGN KEY (id_hotel) REFERENCES Hotel2(id_hotel),
  CONSTRAINT ck_salario_trabajar2 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Trabajar4 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar4 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar4 NOT NULL,

  CONSTRAINT pk_trabajar4 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar4 FOREIGN KEY (id_hotel) REFERENCES Hotel4(id_hotel),
  CONSTRAINT ck_salario_trabajar4 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Empleado2 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado2 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado2 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado2 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi2 NOT NULL,

  CONSTRAINT pk_id_empleado2 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Empleado4 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado4 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado4 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado4 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi4 NOT NULL,

  CONSTRAINT pk_id_empleado4 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Reservar2 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Reservar4 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Suministrar2 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar2 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum2 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum2 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum2 NOT NULL,

  CONSTRAINT pk_suministrar2 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum2 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir2(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum2 FOREIGN KEY (id_hotel) REFERENCES Hotel2(id_hotel)
);

-- >>> CREATE TABLE Suministrar4 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar4 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum4 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum4 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum4 NOT NULL,

  CONSTRAINT pk_suministrar4 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum4 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir2(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum4 FOREIGN KEY (id_hotel) REFERENCES Hotel4(id_hotel)
);


-- =========================================================================
-- CLAVES AJENAS / ALTER TABLE
-- =========================================================================
-- >>> ALTER TABLE Hotel2 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel2 ADD CONSTRAINT fk_id_director2 FOREIGN KEY (id_director) REFERENCES Empleado2(id_empleado);

-- >>> ALTER TABLE Hotel4 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel4 ADD CONSTRAINT fk_id_director4 FOREIGN KEY (id_director) REFERENCES Empleado4(id_empleado);

-- >>> ALTER TABLE Trabajar2 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar2 ADD CONSTRAINT fk_id_empleado_trabajar2 FOREIGN KEY (id_empleado) REFERENCES Empleado2(id_empleado);

-- >>> ALTER TABLE Trabajar4 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar4 ADD CONSTRAINT fk_id_empleado_trabajar4 FOREIGN KEY (id_empleado) REFERENCES Empleado4(id_empleado);

-- >>> ALTER TABLE Reservar2 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar2 ADD CONSTRAINT fk_id_cliente_reservar2 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

-- >>> ALTER TABLE Reservar4 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar4 ADD CONSTRAINT fk_id_cliente_reservar4 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

