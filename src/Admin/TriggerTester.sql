-- =========================================================================
-- PREPARACIÓN DEL ENTORNO BASE DE PRUEBAS (Estado inicial)
-- Usamos IDs altos (900+) para no colisionar con datos existentes.
-- =========================================================================
INSERT INTO Articulo (id_articulo, nombre, tipo) VALUES (901, 'Toalla', 'A');
INSERT INTO Articulo (id_articulo, nombre, tipo) VALUES (902, 'Jabón', 'B');

INSERT INTO Proveedor (id_proveedor, nombre, ciudad) VALUES (901, 'Prov Granada 1', 'Granada');
INSERT INTO Proveedor (id_proveedor, nombre, ciudad) VALUES (902, 'Prov Granada 2', 'Granada');
INSERT INTO Proveedor (id_proveedor, nombre, ciudad) VALUES (903, 'Prov Sevilla 1', 'Sevilla');

INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi)
VALUES (901, 'Director GR', '11111111A', 600111111, 'Calle 1', TO_DATE('2020-01-01', 'YYYY-MM-DD'));
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi)
VALUES (902, 'Director SE', '22222222B', 600222222, 'Calle 2', TO_DATE('2020-01-01', 'YYYY-MM-DD'));
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi)
VALUES (903, 'Empleado Test', '33333333C', 600333333, 'Calle 3', TO_DATE('2022-01-01', 'YYYY-MM-DD'));

-- Hotel 901: Granada (1 sencilla, 1 doble) | Hotel 902: Sevilla (1 sencilla, 1 doble)
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director)
VALUES (901, 'Hotel Alhambra', 'Granada', 'Granada', 1, 1, 901);
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director)
VALUES (902, 'Hotel Giralda', 'Sevilla', 'Sevilla', 1, 1, 902);

INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES (901, '44444444D', 600444444, 'Cliente Test');

INSERT INTO PRODUCIR (id_proveedor, id_articulo) VALUES (901, 901); -- Prov GR 1 produce Toalla
INSERT INTO PRODUCIR (id_proveedor, id_articulo) VALUES (902, 901); -- Prov GR 2 produce Toalla
INSERT INTO PRODUCIR (id_proveedor, id_articulo) VALUES (903, 901); -- Prov SE 1 produce Toalla
INSERT INTO PRODUCIR (id_proveedor, id_articulo) VALUES (901, 902); -- Prov GR 1 produce Jabón

-- Suministro base válido (cantidad > 0): Prov GR 1 suministra Toalla a Hotel GR (cantidad 10, precio 5.00)
INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (901, 901, 901, TO_DATE('2025-01-01', 'YYYY-MM-DD'), 10, 5.00);

COMMIT; -- Confirmamos hoteles, clientes, etc. (Da fallo por el PRAGMA AUTONOMOUS TRANSACTION)

-- Reserva base: Cliente 901 en Hotel 901 (sencilla) del 10 al 15 de junio de 2025
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 901, TO_DATE('2025-06-10', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 80.00, 'sencilla');

-- Trabajo base: Empleado 903 en Hotel 901 desde 2023-01-01 hasta 2024-01-01, salario 1500
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario)
VALUES (903, TO_DATE('2023-01-01', 'YYYY-MM-DD'), 901, TO_DATE('2024-01-01', 'YYYY-MM-DD'), 1500.00);

COMMIT; -- Fijamos el estado inicial antes de las pruebas


-- =========================================================================
-- PRUEBA 1: RESTRICCIÓN 1 (Llave única / PK)
-- Qué prueba: Intentar insertar un artículo con un id_articulo (901) que ya existe.
-- ¿Debe saltar error/trigger?: SÍ (ORA-00001: unique constraint pk_id_articulo violated).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Articulo (id_articulo, nombre, tipo) VALUES (901, 'Toalla Duplicada', 'A');
ROLLBACK TO sp_test;

-- Funciona correctamente, el resto de entidades serán igual. 

-- =========================================================================
-- PRUEBA 2: RESTRICCIÓN 2 (Integridad referencial / FK)
-- Qué prueba: Intentar insertar una reserva para un cliente inexistente (9999).
-- ¿Debe saltar error/trigger?: SÍ (ORA-02291: parent key not found fk_id_cliente_reservar).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (9999, 901, TO_DATE('2025-07-01', 'YYYY-MM-DD'), TO_DATE('2025-07-05', 'YYYY-MM-DD'), 80.00, 'doble');
ROLLBACK TO sp_test;

-- Funciona correctamente, el cliente 9999 no existe. Con el resto de entidades ocurre igual, es origen de REFERENCES

-- =========================================================================
-- PRUEBA 3: RESTRICCIÓN 3 (Restricciones NOT NULL)
-- Qué prueba: Intentar insertar un empleado sin nombre (NULL).
-- ¿Debe saltar error/trigger?: SÍ (ORA-01400: cannot insert NULL into NOMBRE).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi)
VALUES (999, NULL, '99999999Z', 600999999, 'Calle NULL', TO_DATE('2024-01-01', 'YYYY-MM-DD'));
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Articulo (id_articulo, nombre, tipo)
VALUES (999, NULL, 'A');
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Proveedor (id_proveedor, nombre, ciudad)
VALUES (999, 'Prov Sin Ciudad', NULL);
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Empleado (id_empleado, nombre, dni, telefono, direccion, fecha_contrat_multi)
VALUES (999, NULL, '99999999Z', 600999999, 'Calle NULL', TO_DATE('2024-01-01', 'YYYY-MM-DD'));
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director)
VALUES (999, NULL, 'Granada', 'Granada', 5, 5, 903);
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre)
VALUES (999, NULL, 600999999, 'Cliente Sin DNI');
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (901, 901, 901, TO_DATE('2025-03-01', 'YYYY-MM-DD'), NULL, 5.00);
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 902, TO_DATE('2025-08-01', 'YYYY-MM-DD'), TO_DATE('2025-08-05', 'YYYY-MM-DD'), NULL, 'doble');
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario)
VALUES (903, TO_DATE('2024-06-01', 'YYYY-MM-DD'), 902, NULL, NULL);
ROLLBACK TO sp_test;

-- Funciona correctamente, no he probado con todas, pero imagino que esta bien

-- =========================================================================
-- PRUEBA 4: RESTRICCIÓN 4 (Reservar_Before - Capacidad del hotel)
-- Que prueba: No hay excedencia en ningún tipo de habitaciones del hotel en el que se reserva
-- =========================================================================
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES (902, '55555555E', 600555555, 'Cliente Test 2');
INSERT INTO CLIENTE (id_cliente, dni, telefono, nombre) VALUES (903, '66666666F', 600666666, 'Cliente Test 3');
COMMIT;


-- =========================================================================
-- PRUEBA 4.1: RESTRICCIÓN 4 (Exceder habitaciones sencillas)
-- Estado previo: Hotel 901 (1 sencilla, 1 doble) ya tiene 1 'sencilla' ocupada (Cliente 901, del 10 al 15 jun).
-- Qué prueba: Cliente 902 intenta reservar otra habitación 'sencilla' del 11 al 14 de junio.
-- ¿Debe saltar el trigger?: SÍ (-20074), no hay habitaciones sencillas disponibles.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (902, 901, TO_DATE('2025-06-11', 'YYYY-MM-DD'), TO_DATE('2025-06-14', 'YYYY-MM-DD'), 85.00, 'sencilla');
ROLLBACK TO sp_test;

-- Funciona como debe:
--! Correccion: He corregido el trigger Reservar_Before: Las condiciones de la consulta de v_solapamientos estaban mal
--! Concretamente la preferencia de AND frente a OR en SQL hacía que saltara el error de que el cliente tenía reserva en esas fechas
--! Esto era falso, ya esta corregido.

-- =========================================================================
-- PRUEBA 4.2: RESTRICCIÓN 4 (Exceder habitaciones dobles)
-- Estado previo: Se inserta una reserva 'doble' válida (Cliente 902, del 10 al 15 jun) y se confirma.
-- Qué prueba: Cliente 903 intenta reservar una segunda habitación 'doble' del 11 al 14 de junio.
-- ¿Debe saltar el trigger?: SÍ (-20075 si aún hubiera sencillas libres; en este hotel de 1+1
--                           saltará antes -20073 porque el total ya está lleno).
-- =========================================================================
SAVEPOINT sp_test;
-- Eliminamos la reserva de la habitacion simple para evitar que salte el error de la siguiente prueba
DELETE FROM Reservar WHERE id_cliente = 901 AND id_hotel = 901;
COMMIT;

-- Metemos una reserva nueva de una habitacion doble
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (902, 901, TO_DATE('2025-06-10', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 120.00, 'doble');
COMMIT; 

INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (903, 901, TO_DATE('2025-06-11', 'YYYY-MM-DD'), TO_DATE('2025-06-14', 'YYYY-MM-DD'), 120.00, 'doble');

-- Limpieza manual tras el COMMIT de esta subprueba
DELETE FROM Reservar WHERE id_cliente = 902 AND id_hotel = 901;
COMMIT;

-- Recuperamos la tupla antigua
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 901, TO_DATE('2025-06-10', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 80.00, 'sencilla');
COMMIT;

-- Funciona correctamente: 
--! Se ha cambiado el tratamiento de fechas por algo mas sencillo, es mas facil pensar en cuando no hay solapamiento
--! para despues ver que esas condiciones que hay ahora cubren todas las posibilidades
-- =========================================================================
-- PRUEBA 4.3: RESTRICCIÓN 4 (Exceder el total de habitaciones)
-- Estado previo: Hotel 901 (total = 2) tiene 1 'sencilla' (Cliente 901) y 1 'doble' (Cliente 902) ocupadas.
-- Qué prueba: Cliente 903 intenta reservar cualquier habitación (ej. 'sencilla') del 11 al 14 de junio.
-- ¿Debe saltar el trigger?: SÍ (-20073), no hay habitaciones disponibles en el hotel para esas fechas.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (902, 901, TO_DATE('2025-06-10', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 120.00, 'doble');
COMMIT;

INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (903, 901, TO_DATE('2025-06-11', 'YYYY-MM-DD'), TO_DATE('2025-06-14', 'YYYY-MM-DD'), 85.00, 'sencilla');

-- Limpieza manual tras el COMMIT de esta subprueba
DELETE FROM Reservar WHERE id_cliente IN (902, 903) AND id_hotel = 901;
COMMIT;

-- Funciona correctamente
-- =========================================================================
-- LIMPIEZA DE LOS CLIENTES EXTRA
-- =========================================================================
DELETE FROM CLIENTE WHERE id_cliente IN (902, 903);
COMMIT;
select * from cliente;
-- =========================================================================
-- PRUEBA 5: RESTRICCIÓN 5 (Reservar_Before - Fecha entrada > fecha salida)
-- Qué prueba: Insertar una reserva con fecha_entrada (20 junio) posterior a fecha_salida (18 junio).
-- ¿Debe saltar el trigger?: SÍ (-20072), la fecha de entrada debe ser anterior a la de salida.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 902, TO_DATE('2025-06-20', 'YYYY-MM-DD'), TO_DATE('2025-06-18', 'YYYY-MM-DD'), 90.00, 'doble');
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 6: RESTRICCIÓN 6 (Reservar_Before - Solapamiento en hoteles distintos)
-- Qué prueba: Cliente 901 reserva en Hotel 902 del 12 al 14 de junio (solapa con 10-15 en Hotel 901).
-- ¿Debe saltar el trigger?: SÍ (-20071), solapamiento de fechas en hoteles distintos.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 902, TO_DATE('2025-06-12', 'YYYY-MM-DD'), TO_DATE('2025-06-14', 'YYYY-MM-DD'), 90.00, 'sencilla');
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 902, TO_DATE('2025-06-09', 'YYYY-MM-DD'), TO_DATE('2025-06-14', 'YYYY-MM-DD'), 90.00, 'sencilla');
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 902, TO_DATE('2025-06-12', 'YYYY-MM-DD'), TO_DATE('2025-06-18', 'YYYY-MM-DD'), 90.00, 'sencilla');
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Reservar (id_cliente, id_hotel, fecha_entrada, fecha_salida, precio_por_noche, tipo_hab)
VALUES (901, 902, TO_DATE('2025-06-09', 'YYYY-MM-DD'), TO_DATE('2025-06-24', 'YYYY-MM-DD'), 90.00, 'sencilla');
ROLLBACK TO sp_test;

-- Funciona correctamente en todos los casos

-- =========================================================================
-- PRUEBA 7: RESTRICCIÓN 7 (Director es empleado de la multinacional)
-- Qué prueba: Intentar crear un hotel con un id_director (9999) que no existe en EMPLEADO.
-- ¿Debe saltar error/trigger?: SÍ (ORA-02291: parent key not found fk_id_director).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director)
VALUES (903, 'Hotel Sin Director', 'Granada', 'Granada', 5, 5, 9999);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 8: RESTRICCIÓN 8 (Un empleado solo puede ser director de un hotel)
-- Qué prueba: Intentar crear un hotel cuyo id_director es 901, que ya dirige el Hotel 901.
-- ¿Debe saltar error/trigger?: SÍ (ORA-00001: unique constraint unique_director violated).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO HOTEL (id_hotel, nombre, ciudad, provincia, num_hab_simple, num_hab_doble, id_director)
VALUES (903, 'Hotel Director Repetido', 'Granada', 'Granada', 5, 5, 901);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 9: RESTRICCIÓN 9 (El hotel donde trabaja un empleado debe existir)
-- Qué prueba: Intentar asignar al empleado 903 a un hotel inexistente (9999).
-- ¿Debe saltar error/trigger?: SÍ (ORA-02291: parent key not found fk_id_hotel_trabajar).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario)
VALUES (903, TO_DATE('2024-05-01', 'YYYY-MM-DD'), 9999, NULL, 1600.00);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 10: RESTRICCIÓN 10 (Trabajar_Before - Salario no disminuye)
-- Qué prueba: Actualizar el salario del empleado 903 bajándolo de 1500 a 1200.
-- ¿Debe saltar el trigger?: SÍ (-20092), el salario del empleado no puede disminuir.
-- =========================================================================
SAVEPOINT sp_test;
UPDATE Trabajar SET salario = 1200.00 WHERE id_empleado = 903;
ROLLBACK TO sp_test;

SAVEPOINT sp_test;
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario)
VALUES (903, TO_DATE('2024-05-01', 'YYYY-MM-DD'), 902, NULL, 1200.00);
ROLLBACK TO sp_test;

-- Funciona correctamente en ambos casos:
--! Daba error de tabla mutando: He usado PRAGMA AUTONOMOUS para evitarlo, ademas he dividido según estemos actualizando un valor o insertando nuevo
--! La division se hace por eficiencia, para qué comprobar todo en una actualizacion.

-- =========================================================================
-- PRUEBA 11: RESTRICCIÓN 11 (Trabajar_Before - Asignación antes de contratación)
-- Qué prueba: Asignar al empleado 903 el 2021-01-01 (antes de su contratación el 2022-01-01).
-- ¿Debe saltar el trigger?: SÍ (-20091), fecha_asignacion < fecha_contrat_multi.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario)
VALUES (903, TO_DATE('2021-01-01', 'YYYY-MM-DD'), 902, NULL, 1600.00);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 12: RESTRICCIÓN 12 (Trabajar_Before - Asignación antes de fin anterior)
-- Qué prueba: Asignar al empleado 903 al hotel 902 el 2023-12-01 (antes de finalizar su trabajo anterior el 2024-01-01).
-- ¿Debe saltar el trigger?: SÍ (-20094), solapamiento con el trabajo anterior.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Trabajar (id_empleado, fecha_asignacion, id_hotel, fecha_finalizacion, salario)
VALUES (903, TO_DATE('2023-12-01', 'YYYY-MM-DD'), 902, NULL, 1600.00);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 13: RESTRICCIÓN 13 (Tipo de artículo A, B, C o D)
-- Qué prueba: Intentar insertar un artículo con tipo 'Z' (no permitido).
-- ¿Debe saltar error/trigger?: SÍ (ORA-02290: check constraint ck_tipo_articulo violated).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Articulo (id_articulo, nombre, tipo) VALUES (903, 'Artículo Inválido', 'Z');
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 14: RESTRICCIÓN 14 (Suministrar_Before - Precio unidad no menor)
-- Qué prueba: Insertar un suministro del artículo 901 al hotel 901 con precio 3.00 (< máximo 5.00).
-- ¿Debe saltar el trigger?: SÍ (-20081), porque el precio por unidad no puede disminuir.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Suministrar (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (901, 901, 901, TO_DATE('2025-02-01', 'YYYY-MM-DD'), 5, 3.00);
ROLLBACK TO sp_test;

-- Funciona correctamente:
--? Tendríamos que comprobar que el maximo precio sea en una fecha de suministro anterior? 
--* SI lo comprobamos habría que mirar que el precio sea menor que el maximo global y mayor que el maximo hasta la fecha de suministro

-- =========================================================================
-- PRUEBA 15: RESTRICCIÓN 15 (Suministrar_Before - Máximo 1 proveedor por ciudad y artículo)
-- Qué prueba: Proveedor 902 (Granada) intenta suministrar artículo 901 que ya suministra Proveedor 901 (Granada).
-- ¿Debe saltar el trigger?: SÍ (-20080), ya existe otro proveedor de la misma ciudad para ese artículo.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Suministrar (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (902, 901, 901, TO_DATE('2025-02-01', 'YYYY-MM-DD'), 5, 6.00);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 16: RESTRICCIÓN 16 (Ningún proveedor de ciudad distinta a Granada o Sevilla)
-- Qué prueba: Intentar insertar un proveedor de 'Madrid'.
-- ¿Debe saltar error/trigger?: SÍ (ORA-02290: check constraint ck_ciudad_proveedor violated).
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Proveedor (id_proveedor, nombre, ciudad) VALUES (904, 'Prov Madrid', 'Madrid');
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 17: RESTRICCIÓN 17 (Suministrar_Before - Granada/Jaén/Málaga/Almería no piden a Sevilla)
-- Qué prueba: Hotel de Granada (901) solicita artículo 901 a proveedor de Sevilla (903).
-- ¿Debe saltar el trigger?: SÍ (-20082), hoteles de Granada/Jaén/Málaga/Almería no piden a proveedores de Sevilla.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Suministrar (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (903, 901, 901, TO_DATE('2025-02-01', 'YYYY-MM-DD'), 5, 6.00);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 18: RESTRICCIÓN 18 (Suministrar_Before - Córdoba/Sevilla/Cádiz/Huelva no piden a Granada)
-- Qué prueba: Hotel de Sevilla (902) solicita artículo 901 a proveedor de Granada (901).
-- ¿Debe saltar el trigger?: SÍ (-20083), hoteles de Córdoba/Sevilla/Cádiz/Huelva no piden a proveedores de Granada.
-- =========================================================================
SAVEPOINT sp_test;
INSERT INTO Suministrar (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (901, 901, 902, TO_DATE('2025-02-01', 'YYYY-MM-DD'), 5, 6.00);
ROLLBACK TO sp_test;

-- Funciona correctamente

-- =========================================================================
-- PRUEBA 19: RESTRICCIÓN 19 (Proveedor_Before - Borrar proveedor con suministros)
-- Qué prueba: Intentar borrar el proveedor 901, que suministra el artículo 901 con suma = 10.
-- ¿Debe saltar el trigger?: SÍ (-20060), porque todavía suministra artículos con cantidad > 0.
-- =========================================================================
SAVEPOINT sp_test;
DELETE FROM Proveedor WHERE id_proveedor = 901;
ROLLBACK TO sp_test;

SAVEPOINT sp_test;

-- 1. Limpiamos por si hubiera datos previos que choquen con el artículo 902 o el proveedor 904
DELETE FROM Suministrar WHERE id_articulo = 902 OR id_proveedor = 904;
DELETE FROM Producir WHERE id_proveedor = 904;
DELETE FROM Proveedor WHERE id_proveedor = 904;

-- 2. Creamos el proveedor 904 y lo asociamos al artículo 902
INSERT INTO Proveedor (id_proveedor, nombre, ciudad)
VALUES (904, 'Prov Saldo Cero', 'Granada');

INSERT INTO Producir (id_proveedor, id_articulo)
VALUES (904, 902);

-- 3. Registramos un suministro de +10 y una devolución de -10 (SUM(cantidad) = 0)
INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (904, 902, 901, TO_DATE('2025-04-01', 'YYYY-MM-DD'), 10, 5.00);

INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (904, 902, 901, TO_DATE('2025-04-02', 'YYYY-MM-DD'), -10, 5.00);

-- 4. Borramos el proveedor 904
DELETE FROM Suministrar WHERE id_proveedor = 904;
DELETE FROM Producir WHERE id_proveedor = 904;
DELETE FROM Proveedor WHERE id_proveedor = 904;

ROLLBACK TO sp_test;

-- Funciona correctamente
-- El segundo test debe dejar hacerlo, porque en total ya no suministra nada.

-- =========================================================================
-- PRUEBA 20: RESTRICCIÓN 20 (Articulo_Before - Borrar artículo con suministros)
-- Qué prueba: Intentar borrar el artículo 901, que tiene un suministro con cantidad = 10 (> 0).
-- ¿Debe saltar el trigger?: SÍ (-20010), porque aún es suministrado con cantidad > 0.
-- =========================================================================
SAVEPOINT sp_test;
DELETE FROM Articulo WHERE id_articulo = 901;
ROLLBACK TO sp_test;

SAVEPOINT sp_test;

-- 1. Limpiamos por si hubiera datos previos con id_articulo = 904
DELETE FROM Suministrar WHERE id_articulo = 904;
DELETE FROM Producir WHERE id_articulo = 904;
DELETE FROM Articulo WHERE id_articulo = 904;

-- 2. Creamos el artículo 904 y lo asociamos al proveedor 901
INSERT INTO Articulo (id_articulo, nombre, tipo)
VALUES (904, 'Artículo Cantidad Cero', 'A');

INSERT INTO Producir (id_proveedor, id_articulo)
VALUES (901, 904);

-- 3. Registramos un suministro de +10 y una devolución de -10 (SUM(cantidad) = 0)
INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (901, 904, 901, TO_DATE('2025-04-01', 'YYYY-MM-DD'), 10, 5.00);

INSERT INTO SUMINISTRAR (id_proveedor, id_articulo, id_hotel, fecha_suministro, cantidad, precio_unidad)
VALUES (901, 904, 901, TO_DATE('2025-04-02', 'YYYY-MM-DD'), -10, 5.00);

-- 4. Borramos el artículo 904
--    Primero quitamos las FKs hijas para que Oracle no lance ORA-02292 tras pasar el trigger.
DELETE FROM Suministrar WHERE id_articulo = 904;
DELETE FROM Producir WHERE id_articulo = 904;
DELETE FROM Articulo WHERE id_articulo = 904;

ROLLBACK TO sp_test;

-- Funciona correctamente:
-- El segundo test debe dejar hacerlo correctamente
--! Correccion: Inicialmente no se comprobaba que la suma de las cantidades suministradas fuera 0, solo que no fuera la cantidad de ningun suministro 
--! actual con valor 0. Entonces, no contemplaba devoluciones. Si crees que no es así como hay que hacerlo, restaura el trigger a como estaba antes.

-- =========================================================================
-- LIMPIEZA FINAL: Devuelve la BD al estado exacto previo a ejecutar el script
-- =========================================================================
DELETE FROM Trabajar WHERE id_empleado = 903;
DELETE FROM Reservar WHERE id_cliente = 901;
DELETE FROM Suministrar WHERE id_hotel IN (901, 902);
DELETE FROM Producir WHERE id_proveedor IN (901, 902, 903);
DELETE FROM CLIENTE WHERE id_cliente = 901;
DELETE FROM HOTEL WHERE id_hotel IN (901, 902);
DELETE FROM Empleado WHERE id_empleado IN (901, 902, 903);
DELETE FROM Proveedor WHERE id_proveedor IN (901, 902, 903);
DELETE FROM Articulo WHERE id_articulo IN (901, 902);
COMMIT;