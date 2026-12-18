-- Articulo
--Errores en Articulo: RAISE_APPLICATION_ERROR(-20010, -20019)
CREATE OR REPLACE TRIGGER Articulo_Before
BEFORE DELETE ON ARTICULO
FOR EACH ROW
DECLARE
    articulos_con_suministro NUMBER;
BEGIN
    --Contamos cuántos suministros de ese artículo tienen cantidad > 0
    SELECT COUNT(*) INTO articulos_con_suministro
        FROM SUMINISTRAR
        WHERE cantidad > 0 
        AND id_articulo=:OLD.id_articulo;

    --Si hay al menos uno con suma > 0, se impide el borrado
    IF articulos_con_suministro > 0 THEN
        raise_application_error(-20010, 'No se puede eliminar el artículo porque todavía es suministrado');
    END IF;
END;

-- Proveedor
--Errores en Proveedor: RAISE_APPLICATION_ERROR(-20060, -20069)
CREATE OR REPLACE TRIGGER Proveedor_Before
BEFORE DELETE ON PROVEEDOR
FOR EACH ROW
DECLARE
    articulos_con_suministro NUMBER;
BEGIN
    --Contamos cuántos artículos distintos suministrados por este proveedor tienen una cantidad total suministrada distinta de 0
    SELECT COUNT(*) INTO articulos_con_suministro
    FROM (
        SELECT id_articulo
        FROM SUMINISTRAR
        WHERE id_proveedor = :OLD.id_proveedor
        GROUP BY id_articulo
        HAVING SUM(cantidad) <> 0
    );

    --Si hay al menos uno con suma > 0, se impide el borrado
    IF articulos_con_suministro > 0 THEN
        raise_application_error(-20060, 'No se puede eliminar el proveedor porque todavía suministra algo');
    END IF;
END;

-- Empleado
--Errores en Empleado: RAISE_APPLICATION_ERROR(-20030, -20039)
CREATE OR REPLACE TRIGGER Trabajar_Before 
BEFORE UPDATE ON Trabajar
FOR EACH ROW 
BEGIN
    IF :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20030, 'El salario del empleado no puede disminuir');
    END IF;
END;
/


-- Hotel
--Errores en Hotel: RAISE_APPLICATION_ERROR(-20040, -20049)

-- Cliente
--Errores en Cliente: RAISE_APPLICATION_ERROR(-20020, -20029)
-- SOLO SE HA COPIADO
CREATE OR REPLACE TRIGGER Cliente_Before 
BEFORE UPDATE ON Trabajar
FOR EACH ROW 
BEGIN
    IF :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20030, 'El salario del empleado no puede disminuir');
    END IF;
END;
/


-- Producir
--Errores en Producir: RAISE_APPLICATION_ERROR(-20050, -20059)

-- Suministrar
--Errores en Suministrar: RAISE_APPLICATION_ERROR(-20080, -20089)
CREATE OR REPLACE TRIGGER Suministrar_Before
BEFORE INSERT OR UPDATE ON Suministrar
FOR EACH ROW
DECLARE
    v_provincia_hotel  Hotel.provincia%TYPE;
    v_max_precio       Suministrar.precio_unidad%TYPE;
    ciudad_nueva PROVEEDOR.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    -- 1. Obtener la provincia del hotel 
    SELECT provincia
    INTO v_provincia_hotel
    FROM Hotel
    WHERE id_hotel = :NEW.id_hotel;

    -- 2. Comprobar restricción 14 (precio por unidad)
    SELECT NVL(MAX(precio_unidad), 0)
    INTO v_max_precio
    FROM Suministrar 
    WHERE id_hotel = :NEW.id_hotel
      AND id_articulo = :NEW.id_articulo;

    --Se inserta la ciudad del nuevo proveedor o proveedor modificado en ciudad_nueva
    SELECT ciudad INTO ciudad_nueva
    FROM PROVEEDOR
    WHERE id_proveedor = :NEW.id_proveedor;

    --Contamos si ya existe OTRO proveedor distinto de esa misma ciudad suministrando ese mismo artículo
    SELECT COUNT(DISTINCT s.id_proveedor) INTO contador_otros_proveedores
    FROM SUMINISTRAR s, PROVEEDOR p
    WHERE s.id_proveedor = p.id_proveedor
    AND s.id_articulo = :NEW.id_articulo
    AND p.ciudad = ciudad_nueva
    AND s.id_proveedor <> :NEW.id_proveedor;


    IF :NEW.precio_unidad < v_max_precio THEN
        RAISE_APPLICATION_ERROR(-20081, 'Error: El precio por unidad no puede ser menor que el precio máximo existente.');
    END IF;

    FOR reg IN (
        SELECT p.ciudad
        FROM Proveedor p
        JOIN Producir pr ON p.id_proveedor = pr.id_proveedor
        WHERE pr.id_proveedor = :NEW.id_proveedor
          AND pr.id_articulo = :NEW.id_articulo
    ) LOOP
        -- Restricción 17: Hoteles orientales no piden a proveedores de Sevilla
        IF v_provincia_hotel IN ('Granada', 'Jaén', 'Málaga', 'Almería') AND reg.ciudad = 'Sevilla' THEN
            RAISE_APPLICATION_ERROR(-20082, 'Error: Un hotel de Granada, Jaén, Málaga o Almería no puede solicitar artículos a un proveedor de Sevilla.');
        END IF;

        -- Restricción 18: Hoteles occidentales no piden a proveedores de Granada
        IF v_provincia_hotel IN ('Córdoba', 'Sevilla', 'Cádiz', 'Huelva') AND reg.ciudad = 'Granada' THEN
            RAISE_APPLICATION_ERROR(-20083, 'Error: Un hotel de Córdoba, Sevilla, Cádiz o Huelva no puede solicitar artículos a un proveedor de Granada.');
        END IF;
    END LOOP;

    --Si ya existe otro proveedor de esa ciudad para ese artículo, lanzamos error
    IF contador_otros_proveedores > 0 THEN
        raise_application_error(-20080, 'El artículo ya es suministrado por otro proveedor de la misma ciudad');
    END IF;
END;
/

-- Reservar
--Errores en Reservar: RAISE_APPLICATION_ERROR(-20070, -20079)
CREATE OR REPLACE TRIGGER Reservar_Before
BEFORE INSERT OR UPDATE ON Reservar
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION; -- Evita el error de tabla mutante de forma directa 
    v_solapamientos NUMBER := 0;
    v_simples NUMBER := 0;
    v_dobles NUMBER := 0;
    v_total NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas NUMBER := 0;

BEGIN
    SELECT COUNT(*)
    INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    SELECT num_hab_simple, num_hab_doble
    INTO v_simples, v_dobles
    FROM Hotel
    WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*)
    INTO v_simples_ocupadas
    FROM Reservar
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada <= fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*)
    INTO v_dobles_ocupadas
    FROM Reservar
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada <= fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;
    
    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;
    

    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT; -- Obligatorio al usar PRAGMA AUTONOMOUS_TRANSACTION !
END;
/



-- Trabajar
--Errores en Trabajar: RAISE_APPLICATION_ERROR(-20090, -20099)
CREATE OR REPLACE TRIGGER Trabajar_Before 
BEFORE INSERT OR UPDATE ON Trabajar
FOR EACH ROW 
DECLARE
    fecha_contratacion date;
    max_fecha_asignacion date;
    max_fecha_finalizacion date;
    last_hotel_id number;

BEGIN
    SELECT fecha_contrat_multi 
    INTO fecha_contratacion
    FROM Empleado 
    WHERE id_empleado = :NEW.id_empleado;

    SELECT MAX(fecha_asignacion)
    INTO max_fecha_asignacion
    FROM Trabajar
    WHERE id_empleado = :NEW.id_empleado;

    SELECT fecha_finalizacion, id_hotel
    INTO max_fecha_finalizacion
    FROM Trabajar
    WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF :NEW.id_hotel = last_hotel_id THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: El empleado ya trabaja en este hotel.');
    ELSE
        IF max_fecha_finalizacion IS NULL then
            RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
        ELSE
            IF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;


END;
/

-- Articulo
--Errores en Articulo: RAISE_APPLICATION_ERROR(-20010, -20019)
CREATE OR REPLACE TRIGGER Articulo_Before
BEFORE DELETE ON ARTICULO
FOR EACH ROW
DECLARE
    articulos_con_suministro NUMBER;
BEGIN
    --Contamos cuántos suministros de ese artículo tienen cantidad > 0
    SELECT COUNT(*) INTO articulos_con_suministro
        FROM SUMINISTRAR
        WHERE cantidad > 0 
        AND id_articulo=:OLD.id_articulo;

    --Si hay al menos uno con suma > 0, se impide el borrado
    IF articulos_con_suministro > 0 THEN
        raise_application_error(-20010, 'No se puede eliminar el artículo porque todavía es suministrado');
    END IF;
END;

-- Proveedor
--Errores en Proveedor: RAISE_APPLICATION_ERROR(-20060, -20069)
CREATE OR REPLACE TRIGGER Proveedor_Before
BEFORE DELETE ON PROVEEDOR
FOR EACH ROW
DECLARE
    articulos_con_suministro NUMBER;
BEGIN
    --Contamos cuántos artículos distintos suministrados por este proveedor tienen una cantidad total suministrada distinta de 0
    SELECT COUNT(*) INTO articulos_con_suministro
    FROM (
        SELECT id_articulo
        FROM SUMINISTRAR
        WHERE id_proveedor = :OLD.id_proveedor
        GROUP BY id_articulo
        HAVING SUM(cantidad) <> 0
    );

    --Si hay al menos uno con suma > 0, se impide el borrado
    IF articulos_con_suministro > 0 THEN
        raise_application_error(-20060, 'No se puede eliminar el proveedor porque todavía suministra algo');
    END IF;
END;

-- Empleado
--Errores en Empleado: RAISE_APPLICATION_ERROR(-20030, -20039)
CREATE OR REPLACE TRIGGER Trabajar_Before 
BEFORE UPDATE ON Trabajar
FOR EACH ROW 
BEGIN
    IF :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20030, 'El salario del empleado no puede disminuir');
    END IF;
END;
/


-- Hotel
--Errores en Hotel: RAISE_APPLICATION_ERROR(-20040, -20049)

-- Cliente
--Errores en Cliente: RAISE_APPLICATION_ERROR(-20020, -20029)
-- SOLO SE HA COPIADO
CREATE OR REPLACE TRIGGER Cliente_Before 
BEFORE UPDATE ON Trabajar
FOR EACH ROW 
BEGIN
    IF :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20030, 'El salario del empleado no puede disminuir');
    END IF;
END;
/


-- Producir
--Errores en Producir: RAISE_APPLICATION_ERROR(-20050, -20059)

-- Suministrar
--Errores en Suministrar: RAISE_APPLICATION_ERROR(-20080, -20089)
CREATE OR REPLACE TRIGGER Suministrar_Before
BEFORE INSERT OR UPDATE ON Suministrar
FOR EACH ROW
DECLARE
    v_provincia_hotel  Hotel.provincia%TYPE;
    v_max_precio       Suministrar.precio_unidad%TYPE;
    ciudad_nueva PROVEEDOR.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    -- 1. Obtener la provincia del hotel 
    SELECT provincia
    INTO v_provincia_hotel
    FROM Hotel
    WHERE id_hotel = :NEW.id_hotel;

    -- 2. Comprobar restricción 14 (precio por unidad)
    SELECT NVL(MAX(precio_unidad), 0)
    INTO v_max_precio
    FROM Suministrar 
    WHERE id_hotel = :NEW.id_hotel
      AND id_articulo = :NEW.id_articulo;

    --Se inserta la ciudad del nuevo proveedor o proveedor modificado en ciudad_nueva
    SELECT ciudad INTO ciudad_nueva
    FROM PROVEEDOR
    WHERE id_proveedor = :NEW.id_proveedor;

    --Contamos si ya existe OTRO proveedor distinto de esa misma ciudad suministrando ese mismo artículo
    SELECT COUNT(DISTINCT s.id_proveedor) INTO contador_otros_proveedores
    FROM SUMINISTRAR s, PROVEEDOR p
    WHERE s.id_proveedor = p.id_proveedor
    AND s.id_articulo = :NEW.id_articulo
    AND p.ciudad = ciudad_nueva
    AND s.id_proveedor <> :NEW.id_proveedor;


    IF :NEW.precio_unidad < v_max_precio THEN
        RAISE_APPLICATION_ERROR(-20081, 'Error: El precio por unidad no puede ser menor que el precio máximo existente.');
    END IF;

    FOR reg IN (
        SELECT p.ciudad
        FROM Proveedor p
        JOIN Producir pr ON p.id_proveedor = pr.id_proveedor
        WHERE pr.id_proveedor = :NEW.id_proveedor
          AND pr.id_articulo = :NEW.id_articulo
    ) LOOP
        -- Restricción 17: Hoteles orientales no piden a proveedores de Sevilla
        IF v_provincia_hotel IN ('Granada', 'Jaén', 'Málaga', 'Almería') AND reg.ciudad = 'Sevilla' THEN
            RAISE_APPLICATION_ERROR(-20082, 'Error: Un hotel de Granada, Jaén, Málaga o Almería no puede solicitar artículos a un proveedor de Sevilla.');
        END IF;

        -- Restricción 18: Hoteles occidentales no piden a proveedores de Granada
        IF v_provincia_hotel IN ('Córdoba', 'Sevilla', 'Cádiz', 'Huelva') AND reg.ciudad = 'Granada' THEN
            RAISE_APPLICATION_ERROR(-20083, 'Error: Un hotel de Córdoba, Sevilla, Cádiz o Huelva no puede solicitar artículos a un proveedor de Granada.');
        END IF;
    END LOOP;

    --Si ya existe otro proveedor de esa ciudad para ese artículo, lanzamos error
    IF contador_otros_proveedores > 0 THEN
        raise_application_error(-20080, 'El artículo ya es suministrado por otro proveedor de la misma ciudad');
    END IF;
END;
/

-- Reservar
--Errores en Reservar: RAISE_APPLICATION_ERROR(-20070, -20079)
CREATE OR REPLACE TRIGGER Reservar_Before
BEFORE INSERT OR UPDATE ON Reservar
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION; -- Evita el error de tabla mutante de forma directa 
    v_solapamientos NUMBER := 0;
    v_simples NUMBER := 0;
    v_dobles NUMBER := 0;
    v_total NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas NUMBER := 0;

BEGIN
    SELECT COUNT(*)
    INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND (:NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada)
      OR  (:NEW.fecha_entrada > fecha_entrada
      AND :NEW.fecha_entrada < fecha_salida)
      OR  (fecha_entrada > :NEW.fecha_entrada
      AND fecha_entrada < :NEW.fecha_salida);

    SELECT num_hab_simple, num_hab_doble
    INTO v_simples, v_dobles
    FROM Hotel
    WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*)
    INTO v_simples_ocupadas
    FROM Reservar
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada <= fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*)
    INTO v_dobles_ocupadas
    FROM Reservar
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada <= fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;
    
    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;
    

    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT; -- Obligatorio al usar PRAGMA AUTONOMOUS_TRANSACTION !
END;
/



-- Trabajar
--Errores en Trabajar: RAISE_APPLICATION_ERROR(-20090, -20099)
CREATE OR REPLACE TRIGGER Trabajar_Before 
BEFORE INSERT OR UPDATE ON Trabajar
FOR EACH ROW 
DECLARE
    fecha_contratacion date;
    max_fecha_asignacion date;
    max_fecha_finalizacion date;
    last_hotel_id number;

BEGIN
    SELECT fecha_contrat_multi 
    INTO fecha_contratacion
    FROM Empleado 
    WHERE id_empleado = :NEW.id_empleado;

    SELECT MAX(fecha_asignacion)
    INTO max_fecha_asignacion
    FROM Trabajar
    WHERE id_empleado = :NEW.id_empleado;

    SELECT fecha_finalizacion, id_hotel
    INTO max_fecha_finalizacion
    FROM Trabajar
    WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF :NEW.id_hotel = last_hotel_id THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: El empleado ya trabaja en este hotel.');
    ELSE
        IF max_fecha_finalizacion IS NULL then
            RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
        ELSE
            IF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;


END;
/

