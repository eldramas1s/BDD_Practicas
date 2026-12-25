-- En proveedor1 solo entran los de Granada
CREATE TABLE Proveedor1 (
  id_proveedor NUMBER,
  nombre       VARCHAR2(255) CONSTRAINT nn_nombre_proveedor1 NOT NULL,
  ciudad       VARCHAR2(255) CONSTRAINT nn_ciudad_proveedor1 NOT NULL,

  CONSTRAINT pk_id_proveedor1 PRIMARY KEY (id_proveedor),
  CONSTRAINT ck_ciudad_proveedor1 CHECK (ciudad = 'Granada')
);

-- En proveedor2 solo entran los de Sevilla
CREATE TABLE Proveedor2 (
  id_proveedor NUMBER,
  nombre       VARCHAR2(255) CONSTRAINT nn_nombre_proveedor1 NOT NULL,
  ciudad       VARCHAR2(255) CONSTRAINT nn_ciudad_proveedor1 NOT NULL,

  CONSTRAINT pk_id_proveedor1 PRIMARY KEY (id_proveedor),
  CONSTRAINT ck_ciudad_proveedor1 CHECK (ciudad = 'Sevilla')
);