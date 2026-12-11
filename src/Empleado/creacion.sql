CREATE TABLE Empleado (
  id_empleado NUMBER,
  nombre varchar(255) CONSTRAINT nn_nombre_empleado NOT NULL,
  dni varchar(9) NOT NULL,
  telefono int,
  direccion varchar(255),
  fecha_contrat_multi date CONSTRAINT nn_fecha_contrat_multi NOT NULL,
  
  CONSTRAINT pk_id_empleado PRIMARY KEY(id_empleado)
);