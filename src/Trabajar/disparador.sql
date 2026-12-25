-- =========================================================================
-- DISPARADORES PARA Trabajar1..Trabajar8
-- Errores en Trabajar: RAISE_APPLICATION_ERROR(-20091, -20094)
-- =========================================================================

-- Trabajar1 (Almería - hotel2)
CREATE OR REPLACE TRIGGER Trabajar1_Before 
BEFORE INSERT OR UPDATE ON Trabajar1
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    -- 1. Comprobar que la fecha de asignación no sea anterior a la contratación (LOCAL: Empleado1)
    SELECT fecha_contrat_multi 
    INTO fecha_contratacion
    FROM Empleado1 
    WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    -- 2. Comprobar que no se baje el salario en un UPDATE (Restricción 10)
    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    -- 3. Comprobar historial solo en INSERT (GLOBAL: vista Trabajar)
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

    COMMIT;
END;
/

-- Trabajar2 (Cádiz - hotel4)
CREATE OR REPLACE TRIGGER Trabajar2_Before 
BEFORE INSERT OR UPDATE ON Trabajar2
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado2 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- Trabajar3 (Córdoba - hotel3)
CREATE OR REPLACE TRIGGER Trabajar3_Before 
BEFORE INSERT OR UPDATE ON Trabajar3
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado3 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- Trabajar4 (Huelva - hotel4)
CREATE OR REPLACE TRIGGER Trabajar4_Before 
BEFORE INSERT OR UPDATE ON Trabajar4
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado4 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- Trabajar5 (Jaén - hotel1)
CREATE OR REPLACE TRIGGER Trabajar5_Before 
BEFORE INSERT OR UPDATE ON Trabajar5
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado5 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- Trabajar6 (Sevilla - hotel3)
CREATE OR REPLACE TRIGGER Trabajar6_Before 
BEFORE INSERT OR UPDATE ON Trabajar6
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado6 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- Trabajar7 (Málaga - hotel2)
CREATE OR REPLACE TRIGGER Trabajar7_Before 
BEFORE INSERT OR UPDATE ON Trabajar7
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado7 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/

-- Trabajar8 (Granada - hotel1)
CREATE OR REPLACE TRIGGER Trabajar8_Before 
BEFORE INSERT OR UPDATE ON Trabajar8
FOR EACH ROW 
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    fecha_contratacion     DATE;
    max_fecha_asignacion   DATE;
    max_fecha_finalizacion DATE;
    last_wage              NUMBER;
BEGIN
    SELECT fecha_contrat_multi INTO fecha_contratacion
    FROM Empleado8 WHERE id_empleado = :NEW.id_empleado;

    IF :NEW.fecha_asignacion < fecha_contratacion THEN
        RAISE_APPLICATION_ERROR(-20091, 'Error: La fecha de asignación no puede ser anterior a la fecha de contratación del empleado en la multinacional.');
    END IF;

    IF UPDATING AND :NEW.salario < :OLD.salario THEN
        RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
    END IF;

    IF INSERTING THEN
        SELECT MAX(fecha_asignacion) INTO max_fecha_asignacion
        FROM Trabajar WHERE id_empleado = :NEW.id_empleado;

        IF max_fecha_asignacion IS NOT NULL THEN
            SELECT fecha_finalizacion, salario INTO max_fecha_finalizacion, last_wage
            FROM Trabajar
            WHERE id_empleado = :NEW.id_empleado AND fecha_asignacion = max_fecha_asignacion;

            IF last_wage > :NEW.salario THEN
                RAISE_APPLICATION_ERROR(-20092, 'Error: No se le puede reducir el salario a un empleado.');
            ELSIF max_fecha_finalizacion IS NULL THEN
                RAISE_APPLICATION_ERROR(-20093, 'Error: El empleado tiene un trabajo activo en otro hotel.');
            ELSIF :NEW.fecha_asignacion <= max_fecha_finalizacion THEN
                RAISE_APPLICATION_ERROR(-20094, 'Error: La fecha de asignación no puede ser anterior o igual a la fecha de finalización del trabajo anterior.');
            END IF;
        END IF;
    END IF;

    COMMIT;
END;
/