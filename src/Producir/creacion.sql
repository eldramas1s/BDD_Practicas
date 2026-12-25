-- En Producir1 entran las producciones de los proveedores de Granada
CREATE TABLE Producir1 (
  id_proveedor NUMBER,
  id_articulo  NUMBER,

  CONSTRAINT pk_producir1 PRIMARY KEY (id_proveedor, id_articulo),
  CONSTRAINT fk_id_proveedor_producir1 FOREIGN KEY (id_proveedor) REFERENCES Proveedor1(id_proveedor),
  CONSTRAINT fk_id_articulo_producir1  FOREIGN KEY (id_articulo)  REFERENCES Articulo(id_articulo)
);

-- En Producir1 entran las producciones de los proveedores de Sevilla
CREATE TABLE Producir2 (
  id_proveedor NUMBER,
  id_articulo  NUMBER,

  CONSTRAINT pk_producir2 PRIMARY KEY (id_proveedor, id_articulo),
  CONSTRAINT fk_id_proveedor_producir2 FOREIGN KEY (id_proveedor) REFERENCES Proveedor2(id_proveedor),
  CONSTRAINT fk_id_articulo_producir2  FOREIGN KEY (id_articulo)  REFERENCES Articulo(id_articulo)
);