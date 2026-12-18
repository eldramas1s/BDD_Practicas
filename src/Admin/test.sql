-- Empleados (telefono numérico)
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi) VALUES
  (1, 'Ana López',  '11111111A', 600111111, 'C/ Recogidas 10',     DATE '2022-01-10');
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi) VALUES
  (2, 'Luis Pérez', '22222222B', 600222222, 'Av. Constitución 5', DATE '2023-03-01');
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi) VALUES
  (3, 'Marta Ruiz', '33333333C', 600333333, 'C/ Sierpes 12',       DATE '2021-06-15');

-- Hoteles (cumplen num_hab_simple + num_hab_doble > 0 y id_director único)
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director) VALUES
  (1, 'Hotel Alhambra', 'Granada', 'Granada', 2, 1, 1);
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director) VALUES
  (2, 'Hotel Giralda',  'Sevilla', 'Sevilla', 2, 2, 2);

-- Clientes (columna id_cliente y teléfono >= 1000000)
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES
  (1, '44444444D', 611111111, 'Carlos Gómez');
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES
  (2, '55555555E', 611222222, 'Elena Martín');

-- Proveedores
INSERT INTO Proveedor (id_proveedor, nombre, ciudad) VALUES
  (1, 'Suministros Sur',   'Granada');
INSERT INTO Proveedor (id_proveedor, nombre, ciudad) VALUES
  (2, 'Logística Betis', 'Sevilla');

-- Artículos
INSERT INTO Articulo (id_articulo, nombre, tipo) VALUES
  (1, 'Sábana algodón', 'A');
INSERT INTO Articulo (id_articulo, nombre, tipo) VALUES
  (2, 'Gel baño',       'B');

-- Asignaciones laborales
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario) VALUES
  (1, DATE '2022-02-01', 1, DATE '2024-01-31', 1800.00);
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario) VALUES
  (2, DATE '2023-04-01', 2, NULL,                 1900.00);

-- Reservas (tipo_hab en 'sencilla' | 'doble')
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab) VALUES
  (1, 1, DATE '2026-07-10', DATE '2026-07-15', 90.00, 'sencilla');

-- Catálogo y suministros
INSERT INTO PRODUCIR (id_proveedor, id_articulo) VALUES (1, 1);
INSERT INTO PRODUCIR (id_proveedor, id_articulo) VALUES (2, 2);

INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad) VALUES
  (1, 1, 1, DATE '2026-01-15', 20, 12.50);
INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad) VALUES
  (2, 2, 2, DATE '2026-01-20',  0,  3.00);

SAVEPOINT base_ok;
commit;
--------------------------------------------------------------------------------------------------------------------------------------------

-- [1] Llave única (PK / UNIQUE)
SAVEPOINT t1;
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES (1, '99999999Z', 699999999, 'Duplicado PK'); -- FALLA pk_cliente
UPDATE HOTEL SET id_director = 1 WHERE id_hotel = 2; -- FALLA unique_director
-- Nota: si añades UNIQUE en CLIENTE.dni, descomenta:
-- INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES (3, '44444444D', 699999998, 'Duplicado DNI');
ROLLBACK TO SAVEPOINT t1;

-- [2] Integridad referencial
SAVEPOINT t2;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (999, 1, DATE '2026-08-01', DATE '2026-08-03', 80.00, 'sencilla'); -- FALLA fk_id_cliente_reservar



-- Da fallo y no sabemos por qué exactamente
UPDATE Reservar SET id_hotel = 999 WHERE id_cliente = 1 AND id_hotel = 1 AND fecha_entrada = DATE '2026-07-10'; -- FALLA
DELETE FROM HOTEL WHERE id_hotel = 1; -- FALLA (referenciado en Reservar/Trabajar/SUMINISTRAR)
ROLLBACK TO SAVEPOINT t2;

-- [3] Restricciones NOT NULL y CHECK oportunas
SAVEPOINT t3;
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi)
VALUES (9, 'Sin DNI', NULL, 600000000, 'Dir', DATE '2025-01-01'); -- FALLA NOT NULL dni
UPDATE HOTEL SET nombre = NULL WHERE id_hotel = 1; -- FALLA nn_hotel_nombre
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES (3, '66666666F', 12, 'Tel corto'); -- FALLA ck_telefono_cliente
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director)
VALUES (3, 'Sin Habs', 'Granada', 'Granada', 0, 0, 3); -- FALLA ck_hotel_min_hab
DELETE FROM CLIENTE WHERE id_cliente = 2; -- VÁLIDO si no tiene reservas
ROLLBACK TO SAVEPOINT t3;

-- [4] Capacidad de habitaciones (sencilla, doble y total)
SAVEPOINT t4;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (2, 1, DATE '2026-07-16', DATE '2026-07-20', 95.00, 'sencilla'); -- VÁLIDO (2/2 sencillas)
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (4, 1, DATE '2026-08-01', DATE '2026-08-13', 95.00, 'doble'); -- FALLA (excede sencillas)
UPDATE Reservar SET tipo_hab = 'sencilla'
WHERE id_cliente = 4 AND id_hotel = 1 AND fecha_entrada = DATE '2026-08-01'; -- VÁLIDO si hay doble libre
DELETE FROM Reservar WHERE id_cliente = 1 AND id_hotel = 1 AND fecha_entrada = DATE '2026-07-10';
ROLLBACK TO SAVEPOINT t4;
commit;
-- [5] fecha_entrada <= fecha_salida
SAVEPOINT t5;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (2, 2, DATE '2026-09-10', DATE '2026-09-05', 110.00, 'doble'); -- FALLA
UPDATE Reservar SET fecha_salida = DATE '2026-07-01'
WHERE id_cliente = 2 AND id_hotel = 1 AND fecha_entrada = DATE '2026-07-16'; -- FALLA
DELETE FROM Reservar WHERE id_cliente = 1 AND id_hotel = 1 AND fecha_entrada = DATE '2026-07-10'; -- VÁLIDO
ROLLBACK TO SAVEPOINT t5;

-- [6] Sin reservas solapadas en distintos hoteles para el mismo cliente
SAVEPOINT t6;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (2, 2, DATE '2026-07-12', DATE '2026-07-16', 120.00, 'doble'); -- FALLA
UPDATE Reservar SET tipo_hab = 'doble'
WHERE id_cliente = 2 AND id_hotel = 1 AND fecha_entrada = DATE '2026-08-01'; -- FALLA si solapa
DELETE FROM Reservar WHERE id_cliente = 1 AND id_hotel = 1 AND fecha_entrada = DATE '2026-07-10'; -- VÁLIDO
ROLLBACK TO SAVEPOINT t6;

DELETE FROM Reservar WHERE id_cliente = 2 AND id_hotel = 2 AND fecha_entrada = DATE '2026-07-12'; -- VÁLIDO
commit;
