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
/