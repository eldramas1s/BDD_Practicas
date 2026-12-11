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