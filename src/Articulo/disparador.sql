--Errores en Articulo: RAISE_APPLICATION_ERROR(-20010, -20019)
--CREATE OR REPLACE TRIGGER Articulo_Before
--BEFORE DELETE ON ARTICULO
--FOR EACH ROW
--DECLARE
--    articulos_con_suministro NUMBER;
--BEGIN
    --Contamos cuántos suministros de ese artículo tienen cantidad > 0
--    SELECT COUNT(*) INTO articulos_con_suministro
--        FROM SUMINISTRAR
--        WHERE cantidad > 0 
--       AND id_articulo=:OLD.id_articulo;

    --Si hay al menos uno con suma > 0, se impide el borrado
--    IF articulos_con_suministro > 0 THEN
--        raise_application_error(-20010, 'No se puede eliminar el artículo porque todavía es suministrado');
--   END IF;
--END;
--/

-- Errores en Articulo: RAISE_APPLICATION_ERROR(-20010, -20019)
--! Ya esta en version distribuida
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