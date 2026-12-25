CREATE OR REPLACE TRIGGER Trabajar_Before 
BEFORE INSERT OR UPDATE ON Trabajar
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION; -- Evita el error de tabla mutante (ORA-04091)
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    -- 1. Comprobar que la fecha de asignación no sea anterior a la contratación (Restricción 11)
    SELECT fecha_contrat_multi 
    INTO fecha_contratacion
    FROM Empleado 
    WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    -- 2. Comprobar que no se baje el salario en un UPDATE (Restricción 10)
    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    -- 3. Comprobar historial solo en INSERT (o si cambia la fecha de asignación)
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

    COMMIT; -- Obligatorio al usar PRAGMA AUTONOMOUS_TRANSACTION
END;
/