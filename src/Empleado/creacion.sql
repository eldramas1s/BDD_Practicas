-- Empleado1 (Almería)
CREATE TABLE Empleado1 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado1 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado1 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi1 NOT NULL,

  CONSTRAINT pk_id_empleado1 PRIMARY KEY (id_empleado)
);

-- Empleado2 (Cádiz)
CREATE TABLE Empleado2 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado2 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado2 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi2 NOT NULL,

  CONSTRAINT pk_id_empleado2 PRIMARY KEY (id_empleado)
);

-- Empleado3 (Córdoba)
CREATE TABLE Empleado3 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado3 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado3 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi3 NOT NULL,

  CONSTRAINT pk_id_empleado3 PRIMARY KEY (id_empleado)
);

-- Empleado4 (Huelva)
CREATE TABLE Empleado4 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado4 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado4 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi4 NOT NULL,

  CONSTRAINT pk_id_empleado4 PRIMARY KEY (id_empleado)
);

-- Empleado5 (Jaén)
CREATE TABLE Empleado5 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado5 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado5 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi5 NOT NULL,

  CONSTRAINT pk_id_empleado5 PRIMARY KEY (id_empleado)
);

-- Empleado6 (Sevilla)
CREATE TABLE Empleado6 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado6 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado6 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi6 NOT NULL,

  CONSTRAINT pk_id_empleado6 PRIMARY KEY (id_empleado)
);

-- Empleado7 (Málaga)
CREATE TABLE Empleado7 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado7 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado7 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi7 NOT NULL,

  CONSTRAINT pk_id_empleado7 PRIMARY KEY (id_empleado)
);

-- Empleado8 (Granada)
CREATE TABLE Empleado8 (
  id_empleado         NUMBER,
  nombre              VARCHAR2(255) CONSTRAINT nn_nombre_empleado8 NOT NULL,
  dni                 VARCHAR2(9)   CONSTRAINT nn_dni_empleado8 NOT NULL,
  telefono            INT,
  direccion           VARCHAR2(255),
  fecha_contrat_multi DATE          CONSTRAINT nn_fecha_contrat_multi8 NOT NULL,

  CONSTRAINT pk_id_empleado8 PRIMARY KEY (id_empleado)
);