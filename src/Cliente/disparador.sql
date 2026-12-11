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
