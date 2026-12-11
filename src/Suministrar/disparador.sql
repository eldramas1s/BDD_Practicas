--Errores en Suministrar: RAISE_APPLICATION_ERROR(-20080, -20089)
CREATE OR REPLACE TRIGGER Suministrar_Before
BEFORE INSERT OR UPDATE ON Suministrar
FOR EACH ROW
DECLARE
    v_provincia_hotel  Hotel.provincia%TYPE;
    v_max_precio       Suministrar.precio_unidad%TYPE;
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
END;
/