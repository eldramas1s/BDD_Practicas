-- =========================================================================
-- DISPARADORES PARA Reservar1..Reservar8
-- Errores en Reservar: RAISE_APPLICATION_ERROR(-20071, -20075)
-- =========================================================================

-- Reservar1 (Almería - hotel2)
CREATE OR REPLACE TRIGGER Reservar1_Before
BEFORE INSERT OR UPDATE ON Reservar1
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    -- Consulta GLOBAL (vista Reservar) para comprobar solapamiento en otros hoteles
    SELECT COUNT(*)
    INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    -- Consulta LOCAL (Hotel1)
    SELECT num_hab_simple, num_hab_doble
    INTO v_simples, v_dobles
    FROM Hotel1
    WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    -- Consultas LOCALES (Reservar1) para habitaciones ocupadas de este hotel
    SELECT COUNT(*)
    INTO v_simples_ocupadas
    FROM Reservar1
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*)
    INTO v_dobles_ocupadas
    FROM Reservar1
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar2 (Cádiz - hotel4)
CREATE OR REPLACE TRIGGER Reservar2_Before
BEFORE INSERT OR UPDATE ON Reservar2
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel2 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar2
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar2
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar3 (Córdoba - hotel3)
CREATE OR REPLACE TRIGGER Reservar3_Before
BEFORE INSERT OR UPDATE ON Reservar3
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel3 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar3
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar3
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar4 (Huelva - hotel4)
CREATE OR REPLACE TRIGGER Reservar4_Before
BEFORE INSERT OR UPDATE ON Reservar4
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel4 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar4
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar4
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar5 (Jaén - hotel1)
CREATE OR REPLACE TRIGGER Reservar5_Before
BEFORE INSERT OR UPDATE ON Reservar5
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel5 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar5
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar5
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar6 (Sevilla - hotel3)
CREATE OR REPLACE TRIGGER Reservar6_Before
BEFORE INSERT OR UPDATE ON Reservar6
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel6 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar6
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar6
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar7 (Málaga - hotel2)
CREATE OR REPLACE TRIGGER Reservar7_Before
BEFORE INSERT OR UPDATE ON Reservar7
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel7 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar7
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar7
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/

-- Reservar8 (Granada - hotel1)
CREATE OR REPLACE TRIGGER Reservar8_Before
BEFORE INSERT OR UPDATE ON Reservar8
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Reservar
    WHERE id_cliente = :NEW.id_cliente
      AND id_hotel <> :NEW.id_hotel
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    IF v_solapamientos > 0 THEN
        RAISE_APPLICATION_ERROR(-20071, 'Error: El cliente ya tiene una reserva en otro hotel en esas fechas.');
    END IF;

    SELECT num_hab_simple, num_hab_doble INTO v_simples, v_dobles
    FROM Hotel8 WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    SELECT COUNT(*) INTO v_simples_ocupadas
    FROM Reservar8
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*) INTO v_dobles_ocupadas
    FROM Reservar8
    WHERE id_hotel = :NEW.id_hotel AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida AND :NEW.fecha_salida > fecha_entrada;

    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT;
END;
/