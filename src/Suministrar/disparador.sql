--Errores en Suministrar: RAISE_APPLICATION_ERROR(-20080, -20089)
CREATE OR REPLACE TRIGGER Suministrar_Before
BEFORE INSERT OR UPDATE ON SUMINISTRAR
FOR EACH ROW
DECLARE
    ciudad_nueva PROVEEDOR.ciudad%TYPE;
    contador_otros_proveedores NUMBER;
BEGIN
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

    --Si ya existe otro proveedor de esa ciudad para ese artículo, lanzamos error
    IF contador_otros_proveedores > 0 THEN
        raise_application_error(-20080, 'El artículo ya es suministrado por otro proveedor de la misma ciudad');
    END IF;
END;
/