-- =========================================================================
-- DISPARADORES PARA Suministrar1..Suministrar8
-- Errores en Suministrar: RAISE_APPLICATION_ERROR(-20080, -20089)
-- =========================================================================

-- Suministrar1 (Almería - hotel2 | Proveedor1 / Producir1)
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

-- Suministrar2 (Cádiz - hotel4 | Proveedor2 / Producir2)
CREATE OR REPLACE TRIGGER Suministrar2_Before
BEFORE INSERT OR UPDATE ON Suministrar2
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel2.provincia%TYPE;
    v_max_precio               Suministrar2.precio_unidad%TYPE;
    ciudad_nueva               Proveedor2.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel2 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar2
    WHERE id_hotel = :NEW.id_hotel AND id_articulo = :NEW.id_articulo;

    SELECT ciudad INTO ciudad_nueva
    FROM Proveedor2 WHERE id_proveedor = :NEW.id_proveedor;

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
        FROM Proveedor2 p
        JOIN Producir2 pr ON p.id_proveedor = pr.id_proveedor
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

-- Suministrar3 (Córdoba - hotel3 | Proveedor2 / Producir2)
CREATE OR REPLACE TRIGGER Suministrar3_Before
BEFORE INSERT OR UPDATE ON Suministrar3
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel3.provincia%TYPE;
    v_max_precio               Suministrar3.precio_unidad%TYPE;
    ciudad_nueva               Proveedor2.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel3 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar3
    WHERE id_hotel = :NEW.id_hotel AND id_articulo = :NEW.id_articulo;

    SELECT ciudad INTO ciudad_nueva
    FROM Proveedor2 WHERE id_proveedor = :NEW.id_proveedor;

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
        FROM Proveedor2 p
        JOIN Producir2 pr ON p.id_proveedor = pr.id_proveedor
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

-- Suministrar4 (Huelva - hotel4 | Proveedor2 / Producir2)
CREATE OR REPLACE TRIGGER Suministrar4_Before
BEFORE INSERT OR UPDATE ON Suministrar4
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel4.provincia%TYPE;
    v_max_precio               Suministrar4.precio_unidad%TYPE;
    ciudad_nueva               Proveedor2.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel4 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar4
    WHERE id_hotel = :NEW.id_hotel AND id_articulo = :NEW.id_articulo;

    SELECT ciudad INTO ciudad_nueva
    FROM Proveedor2 WHERE id_proveedor = :NEW.id_proveedor;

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
        FROM Proveedor2 p
        JOIN Producir2 pr ON p.id_proveedor = pr.id_proveedor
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

-- Suministrar5 (Jaén - hotel1 | Proveedor1 / Producir1)
CREATE OR REPLACE TRIGGER Suministrar5_Before
BEFORE INSERT OR UPDATE ON Suministrar5
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel5.provincia%TYPE;
    v_max_precio               Suministrar5.precio_unidad%TYPE;
    ciudad_nueva               Proveedor1.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel5 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar5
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

-- Suministrar6 (Sevilla - hotel3 | Proveedor2 / Producir2)
CREATE OR REPLACE TRIGGER Suministrar6_Before
BEFORE INSERT OR UPDATE ON Suministrar6
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel6.provincia%TYPE;
    v_max_precio               Suministrar6.precio_unidad%TYPE;
    ciudad_nueva               Proveedor2.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel6 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar6
    WHERE id_hotel = :NEW.id_hotel AND id_articulo = :NEW.id_articulo;

    SELECT ciudad INTO ciudad_nueva
    FROM Proveedor2 WHERE id_proveedor = :NEW.id_proveedor;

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
        FROM Proveedor2 p
        JOIN Producir2 pr ON p.id_proveedor = pr.id_proveedor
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

-- Suministrar7 (Málaga - hotel2 | Proveedor1 / Producir1)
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

-- Suministrar8 (Granada - hotel1 | Proveedor1 / Producir1)
CREATE OR REPLACE TRIGGER Suministrar8_Before
BEFORE INSERT OR UPDATE ON Suministrar8
FOR EACH ROW
DECLARE
    v_provincia_hotel          Hotel8.provincia%TYPE;
    v_max_precio               Suministrar8.precio_unidad%TYPE;
    ciudad_nueva               Proveedor1.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
    SELECT provincia INTO v_provincia_hotel
    FROM Hotel8 WHERE id_hotel = :NEW.id_hotel;

    SELECT NVL(MAX(precio_unidad), 0) INTO v_max_precio
    FROM Suministrar8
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