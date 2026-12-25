-- Suministrar1 (Almería)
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

-- Suministrar2 (Cádiz)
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

-- Suministrar3 (Córdoba)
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

-- Suministrar4 (Huelva)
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

-- Suministrar5 (Jaén)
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

-- Suministrar6 (Sevilla)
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

-- Suministrar7 (Málaga)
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

-- Suministrar8 (Granada)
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