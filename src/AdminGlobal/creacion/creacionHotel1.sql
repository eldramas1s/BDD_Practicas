-- =========================================================================
-- CREACIÓN DE TABLAS Y CLAVES AJENAS PARA: hotel1
-- Fecha: vie 25 dic 2026 17:35:11 CET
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

-- >>> CREATE TABLE Hotel5 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel5 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel5_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel5_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel5_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel5_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel5_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel5 NOT NULL,
  CONSTRAINT pk_hotel5 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel5_provincia CHECK (provincia = 'Jaén'),
  CONSTRAINT ck_hotel5_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel5_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel5_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director5 UNIQUE (id_director)
);

-- >>> CREATE TABLE Hotel8 (desde ../src/Hotel/creacion.sql)
CREATE TABLE Hotel8 (
  id_hotel       NUMBER,
  nombre         VARCHAR2(100) CONSTRAINT nn_hotel8_nombre NOT NULL,
  ciudad         VARCHAR2(60)  CONSTRAINT nn_hotel8_ciudad NOT NULL,
  provincia      VARCHAR2(60)  CONSTRAINT nn_hotel8_provincia NOT NULL,
  num_hab_simple NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel8_simple NOT NULL,
  num_hab_doble  NUMBER(4)     DEFAULT 0 CONSTRAINT nn_hotel8_doble NOT NULL,
  id_director    NUMBER        CONSTRAINT nn_id_director_hotel8 NOT NULL,
  CONSTRAINT pk_hotel8 PRIMARY KEY (id_hotel),
  CONSTRAINT ck_hotel8_provincia CHECK (provincia = 'Granada'),
  CONSTRAINT ck_hotel8_hab_simple CHECK (num_hab_simple >= 0),
  CONSTRAINT ck_hotel8_hab_doble CHECK (num_hab_doble >= 0),
  CONSTRAINT ck_hotel8_min_hab CHECK (num_hab_simple + num_hab_doble > 0),
  CONSTRAINT unique_director8 UNIQUE (id_director)
);

-- >>> CREATE TABLE Trabajar5 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar5 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar5 NOT NULL,

  CONSTRAINT pk_trabajar5 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar5 FOREIGN KEY (id_hotel) REFERENCES Hotel5(id_hotel),
  CONSTRAINT ck_salario_trabajar5 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Trabajar8 (desde ../src/Trabajar/creacion.sql)
CREATE TABLE Trabajar8 (
  id_empleado        NUMBER,
  fecha_asignacion   DATE,
  id_hotel           NUMBER,
  fecha_finalizacion DATE,
  salario            DECIMAL(10, 2) CONSTRAINT nn_salario_trabajar8 NOT NULL,

  CONSTRAINT pk_trabajar8 PRIMARY KEY (id_empleado, fecha_asignacion),
  CONSTRAINT fk_id_hotel_trabajar8 FOREIGN KEY (id_hotel) REFERENCES Hotel8(id_hotel),
  CONSTRAINT ck_salario_trabajar8 CHECK (salario >= 0)
);

-- >>> CREATE TABLE Empleado5 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado5 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado5 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado5 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi5 NOT NULL,

  CONSTRAINT pk_id_empleado5 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Empleado8 (desde ../src/Empleado/creacion.sql)
CREATE TABLE Empleado8 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado8 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado8 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi8 NOT NULL,

  CONSTRAINT pk_id_empleado8 PRIMARY KEY (id_empleado)
);

-- >>> CREATE TABLE Cliente (desde ../src/Cliente/creacion.sql)
CREATE TABLE CLIENTE(
    id_cliente NUMBER,
    dni varchar(9) CONSTRAINT nn_dni_cliente NOT NULL,
    telefono NUMBER(15),
    nombre varchar(255) CONSTRAINT nn_nombre_cliente NOT NULL,

    -- Restricciones (Constraints) a nivel de tabla
    CONSTRAINT pk_cliente PRIMARY KEY (id_cliente),
    CONSTRAINT ck_telefono_cliente CHECK (telefono BETWEEN 1000000 AND 999999999999999)

);

-- >>> CREATE TABLE Reservar5 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Reservar8 (desde ../src/Reservar/creacion.sql)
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

-- >>> CREATE TABLE Suministrar5 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar5 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum5 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum5 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum5 NOT NULL,

  CONSTRAINT pk_suministrar5 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum5 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir1(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum5 FOREIGN KEY (id_hotel) REFERENCES Hotel5(id_hotel)
);

-- >>> CREATE TABLE Suministrar8 (desde ../src/Suministrar/creacion.sql)
CREATE TABLE Suministrar8 (
  id_proveedor     NUMBER,
  id_articulo      NUMBER,
  id_hotel         NUMBER,
  fecha_suministro DATE          CONSTRAINT nn_fecha_sum8 NOT NULL,
  cantidad         NUMBER        CONSTRAINT nn_cantidad_sum8 NOT NULL,
  precio_unidad    DECIMAL(9, 2) CONSTRAINT nn_precio_unidad_sum8 NOT NULL,

  CONSTRAINT pk_suministrar8 PRIMARY KEY (id_proveedor, id_articulo, id_hotel, fecha_suministro),
  CONSTRAINT fk_prov_art_sum8 FOREIGN KEY (id_proveedor, id_articulo) REFERENCES Producir1(id_proveedor, id_articulo),
  CONSTRAINT fk_id_hotel_sum8 FOREIGN KEY (id_hotel) REFERENCES Hotel8(id_hotel)
);


-- =========================================================================
-- CLAVES AJENAS / ALTER TABLE
-- =========================================================================
-- >>> ALTER TABLE Hotel5 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel5 ADD CONSTRAINT fk_id_director5 FOREIGN KEY (id_director) REFERENCES Empleado5(id_empleado);

-- >>> ALTER TABLE Hotel8 (desde ../src/Hotel/alter.sql)
ALTER TABLE Hotel8 ADD CONSTRAINT fk_id_director8 FOREIGN KEY (id_director) REFERENCES Empleado8(id_empleado);

-- >>> ALTER TABLE Trabajar5 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar5 ADD CONSTRAINT fk_id_empleado_trabajar5 FOREIGN KEY (id_empleado) REFERENCES Empleado5(id_empleado);

-- >>> ALTER TABLE Trabajar8 (desde ../src/Trabajar/alter.sql)
ALTER TABLE Trabajar8 ADD CONSTRAINT fk_id_empleado_trabajar8 FOREIGN KEY (id_empleado) REFERENCES Empleado8(id_empleado);

-- >>> ALTER TABLE Reservar5 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar5 ADD CONSTRAINT fk_id_cliente_reservar5 FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente);

-- >>> ALTER TABLE Reservar8 (desde ../src/Reservar/alter.sql)
ALTER TABLE Reservar8 ADD CONSTRAINT fk_id_cliente_reservar8 FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente);

