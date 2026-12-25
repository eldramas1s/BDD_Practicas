-- Trabajar1 (Almería)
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

-- Trabajar2 (Cádiz)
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

-- Trabajar3 (Córdoba)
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

-- Trabajar4 (Huelva)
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

-- Trabajar5 (Jaén )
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

-- Trabajar6 (Sevilla)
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

-- Trabajar7 (Málaga)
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

-- Trabajar8 (Granada)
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