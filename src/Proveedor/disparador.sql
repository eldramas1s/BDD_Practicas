-- Errores en Proveedor: RAISE_APPLICATION_ERROR(-20060, -20069)

-- =========================================================================
-- DISPARADOR PARA Proveedor1 (Granada: hotel1 / Málaga: hotel2)
-- =========================================================================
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

-- =========================================================================
-- DISPARADOR PARA Proveedor2 (Sevilla: hotel3 / Cádiz: hotel4)
-- =========================================================================
CREATE OR REPLACE TRIGGER Proveedor2_Before
BEFORE DELETE ON Proveedor2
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