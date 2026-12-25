-- =========================================================================
-- CREACIÓN DE DISPARADORES (TRIGGERS) PARA: hotel2
-- Fecha: vie 25 dic 2026 17:35:16 CET
-- =========================================================================

-- >>> TRIGGERS sobre Articulo (desde ../src/Articulo/disparador.sql)
CREATE OR REPLACE TRIGGER Articulo_Before
BEFORE DELETE ON ARTICULO
FOR EACH ROW
DECLARE
    v_cantidad_total NUMBER;
BEGIN
    -- Sumamos todas las cantidades suministradas a nivel global usando la vista global
    SELECT NVL(SUM(cantidad), 0) INTO v_cantidad_total
    FROM Suministrar
    WHERE id_articulo = :OLD.id_articulo;

    -- Si la cantidad total es distinta de 0, se impide el borrado
    IF v_cantidad_total <> 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'No se puede eliminar el artículo porque la cantidad total suministrada es distinta de 0.');
    END IF;
END;
/

-- >>> TRIGGERS sobre Articulo (desde ../src/AdminLocal/disparadoresTodos.sql)
CREATE OR REPLACE TRIGGER Articulo_Before
BEFORE DELETE ON ARTICULO
FOR EACH ROW
DECLARE
    v_cantidad_total NUMBER;
BEGIN
    -- Sumamos todas las cantidades suministradas (si no hay suministros, NVL devuelve 0)
    SELECT NVL(SUM(cantidad), 0) INTO v_cantidad_total
    FROM SUMINISTRAR
    WHERE id_articulo = :OLD.id_articulo;

    -- Si la cantidad total es distinta de 0 (o > 0), se impide el borrado
    IF v_cantidad_total <> 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'No se puede eliminar el artículo porque la cantidad total suministrada es distinta de 0.');
    END IF;
END;
/

-- >>> TRIGGERS sobre Proveedor1 (desde ../src/Proveedor/disparador.sql)
CREATE OR REPLACE TRIGGER Proveedor1_Before
BEFORE DELETE ON Proveedor1
FOR EACH ROW
DECLARE
    articulos_con_suministro NUMBER;
BEGIN
    -- Contamos cuántos artículos distintos suministrados por este proveedor tienen una cantidad total suministrada distinta de 0
    SELECT COUNT(*) INTO articulos_con_suministro
    FROM (
        SELECT id_articulo
        FROM SUMINISTRAR
        WHERE id_proveedor = :OLD.id_proveedor
        GROUP BY id_articulo
        HAVING SUM(cantidad) <> 0
    );

    -- Si hay al menos uno con suma distinta de 0, se impide el borrado
    IF articulos_con_suministro > 0 THEN
        RAISE_APPLICATION_ERROR(-20060, 'No se puede eliminar el proveedor porque todavía suministra algo');
    END IF;
END;
/

-- >>> TRIGGERS sobre Trabajar1 (desde ../src/Trabajar/disparador.sql)
CREATE OR REPLACE TRIGGER Trabajar1_Before 
BEFORE INSERT OR UPDATE ON Trabajar1
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    -- 1. Comprobar que la fecha de asignación no sea anterior a la contratación (LOCAL: Empleado1)
    SELECT fecha_contrat_multi 
    INTO fecha_contratacion
    FROM Empleado1 
    WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    -- 2. Comprobar que no se baje el salario en un UPDATE (Restricción 10)
    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    -- 3. Comprobar historial solo en INSERT (GLOBAL: vista Trabajar)
    IF INSERTING THEN
        SELECT MAX(fecha_asignacion)
        INTO max_fecha_asignacion
        FROM Trabajar
        WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario
            INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado 
              AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- >>> TRIGGERS sobre Trabajar7 (desde ../src/Trabajar/disparador.sql)
CREATE OR REPLACE TRIGGER Trabajar7_Before 
BEFORE INSERT OR UPDATE ON Trabajar7
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado7 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- >>> TRIGGERS sobre Reservar1 (desde ../src/Reservar/disparador.sql)
CREATE OR REPLACE TRIGGER Reservar1_Before
BEFORE INSERT OR UPDATE ON Reservar1
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    -- Consulta GLOBAL (vista Reservar) para comprobar solapamiento en otros hoteles
    SELECT COUNT(*)
    INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    -- Consulta LOCAL (Hotel1)
    SELECT num_hab_simple, num_hab_doble
    INTO v_simples, v_dobles
    FROM Hotel1
    WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    -- Consultas LOCALES (Reservar1) para habitaciones ocupadas de este hotel
    SELECT COUNT(*)
    INTO v_simples_ocupadas
    FROM Reservar1
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*)
    INTO v_dobles_ocupadas
    FROM Reservar1
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- >>> TRIGGERS sobre Reservar7 (desde ../src/Reservar/disparador.sql)
CREATE OR REPLACE TRIGGER Reservar7_Before
BEFORE INSERT OR UPDATE ON Reservar7
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel7 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar7
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar7
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- >>> TRIGGERS sobre Suministrar1 (desde ../src/Suministrar/disparador.sql)
CREATE OR REPLACE TRIGGER Suministrar1_Before
BEFORE INSERT OR UPDATE ON Suministrar1
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel1.provincia%TYPE;
    v_max_precio               Suministrar1.precio_unidad%TYPE;
    ciudad_nueva               Proveedor1.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    -- 1. Obtener la provincia del hotel (LOCAL)
    SELECT provincia
    INTO v_provincia_hotel
    FROM Hotel1
    WHERE id_hotel = :NEW.id_hotel;

    -- 2. Comprobar restricción 14 (precio por unidad) (LOCAL)
    SELECT NVL(MAX(precio_unidad), 0)
    INTO v_max_precio
    FROM Suministrar1
    WHERE id_hotel = :NEW.id_hotel
      AND id_articulo = :NEW.id_articulo;

    -- Ciudad del proveedor (LOCAL)
    SELECT ciudad INTO ciudad_nueva
    FROM Proveedor1
    WHERE id_proveedor = :NEW.id_proveedor;

    -- Contamos si ya existe OTRO proveedor distinto de esa misma ciudad suministrando ese artículo (GLOBAL)
    SELECT COUNT(DISTINCT s.id_proveedor) INTO contador_otros_proveedores
    FROM SUMINISTRAR s, PROVEEDOR p
    WHERE s.id_proveedor = p.id_proveedor
      AND s.id_articulo = :NEW.id_articulo
      AND p.ciudad = ciudad_nueva
      AND s.id_proveedor <> :NEW.id_proveedor;

    IF :NEW.precio_unidad < v_max_precio THEN
        RAISE_APPLICATION_ERROR(-20081, 'Error: El precio por unidad no puede ser menor que el precio máximo existente.');
    END IF;

    -- Restricciones 17 y 18 (LOCAL)
    FOR reg IN (
        SELECT p.ciudad
        FROM Proveedor1 p
        JOIN Producir1 pr ON p.id_proveedor = pr.id_proveedor
        WHERE pr.id_proveedor = :NEW.id_proveedor
          AND pr.id_articulo = :NEW.id_articulo
    ) LOOP
        IF v_provincia_hotel IN ('Granada', 'Jaén', 'Málaga', 'Almería') AND reg.ciudad = 'Sevilla' THEN
            RAISE_APPLICATION_ERROR(-20082, 'Error: Un hotel de Granada, Jaén, Málaga o Almería no puede solicitar artículos a un proveedor de Sevilla.');
        END IF;

        IF v_provincia_hotel IN ('Córdoba', 'Sevilla', 'Cádiz', 'Huelva') AND reg.ciudad = 'Granada' THEN
            RAISE_APPLICATION_ERROR(-20083, 'Error: Un hotel de Córdoba, Sevilla, Cádiz o Huelva no puede solicitar artículos a un proveedor de Granada.');
        END IF;
    END LOOP;

    IF contador_otros_proveedores > 0 THEN
        RAISE_APPLICATION_ERROR(-20080, 'El artículo ya es suministrado por otro proveedor de la misma ciudad');
    END IF;
END;
/

-- >>> TRIGGERS sobre Suministrar7 (desde ../src/Suministrar/disparador.sql)
CREATE OR REPLACE TRIGGER Suministrar7_Before
BEFORE INSERT OR UPDATE ON Suministrar7
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel7.provincia%TYPE;
    v_max_precio               Suministrar7.precio_unidad%TYPE;
    ciudad_nueva               Proveedor1.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel7 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar7
    WHERE id_hotel = :NEW.id_hotel AND id_articulo = :NEW.id_articulo;

    SELECT ciudad INTO ciudad_nueva
    FROM Proveedor1 WHERE id_proveedor = :NEW.id_proveedor;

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
        FROM Proveedor1 p
        JOIN Producir1 pr ON p.id_proveedor = pr.id_proveedor
        WHERE pr.id_proveedor = :NEW.id_proveedor
          AND pr.id_articulo = :NEW.id_articulo
    ) LOOP
        IF v_provincia_hotel IN ('Granada', 'Jaén', 'Málaga', 'Almería') AND reg.ciudad = 'Sevilla' THEN
            RAISE_APPLICATION_ERROR(-20082, 'Error: Un hotel de Granada, Jaén, Málaga o Almería no puede solicitar artículos a un proveedor de Sevilla.');
        END IF;

        IF v_provincia_hotel IN ('Córdoba', 'Sevilla', 'Cádiz', 'Huelva') AND reg.ciudad = 'Granada' THEN
            RAISE_APPLICATION_ERROR(-20083, 'Error: Un hotel de Córdoba, Sevilla, Cádiz o Huelva no puede solicitar artículos a un proveedor de Granada.');
        END IF;
    END LOOP;

    IF contador_otros_proveedores > 0 THEN
        RAISE_APPLICATION_ERROR(-20080, 'El artículo ya es suministrado por otro proveedor de la misma ciudad');
    END IF;
END;
/

