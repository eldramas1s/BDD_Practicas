CREATE OR REPLACE TRIGGER Reservar_Before
BEFORE INSERT OR UPDATE ON Reservar
FOR EACH ROW
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION; -- Evita el error de tabla mutante
    v_solapamientos    NUMBER := 0;
    v_simples          NUMBER := 0;
    v_dobles           NUMBER := 0;
    v_total            NUMBER := 0;
    v_simples_ocupadas NUMBER := 0;
    v_dobles_ocupadas  NUMBER := 0;
BEGIN
    -- 1. Validar que la fecha de entrada sea anterior a la de salida (Restricción 5)
    IF :NEW.fecha_salida IS NOT NULL AND :NEW.fecha_entrada >= :NEW.fecha_salida THEN
        RAISE_APPLICATION_ERROR(-20072, 'Error: La fecha de entrada debe ser anterior a la fecha de salida.');
    END IF;

    -- 2. Comprobar solapamiento en otros hoteles del mismo cliente (Restricción 6)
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

    -- 3. Obtener capacidad del hotel
    SELECT num_hab_simple, num_hab_doble
    INTO v_simples, v_dobles
    FROM Hotel
    WHERE id_hotel = :NEW.id_hotel;

    v_total := v_simples + v_dobles;

    -- 4. Contar habitaciones ocupadas en esas fechas (con < y > simétricos)
    SELECT COUNT(*)
    INTO v_simples_ocupadas
    FROM Reservar
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'sencilla'
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    SELECT COUNT(*)
    INTO v_dobles_ocupadas
    FROM Reservar
    WHERE id_hotel = :NEW.id_hotel
      AND tipo_hab = 'doble'
      AND :NEW.fecha_entrada < fecha_salida
      AND :NEW.fecha_salida > fecha_entrada;

    -- 5. Validar capacidad total, sencilla y doble (Restricción 4)
    IF v_total - (v_simples_ocupadas + v_dobles_ocupadas) <= 0 THEN
        RAISE_APPLICATION_ERROR(-20073, 'Error: No hay habitaciones disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'sencilla' AND v_simples_ocupadas >= v_simples THEN
        RAISE_APPLICATION_ERROR(-20074, 'Error: No hay habitaciones sencillas disponibles en el hotel para esas fechas.');
    ELSIF :NEW.tipo_hab = 'doble' AND v_dobles_ocupadas >= v_dobles THEN
        RAISE_APPLICATION_ERROR(-20075, 'Error: No hay habitaciones dobles disponibles en el hotel para esas fechas.');
    END IF;

    COMMIT; -- Obligatorio al usar PRAGMA AUTONOMOUS_TRANSACTION
END;
/