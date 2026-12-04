--Errores en Reservar: RAISE_APPLICATION_ERROR(-20070, -20079)
CREATE OR REPLACE TRIGGER Reservar_before 
BEFORE INSERT OR UPDATE ON Reservar
FOR EACH ROW 
BEGIN
    IF :NEW.fecha_salida < :NEW.fecha_entrada THEN
        RAISE_APPLICATION_ERROR(-20070, 'La fecha de salida debe ser posterior a la fecha de entrada');
    END IF;
END;

