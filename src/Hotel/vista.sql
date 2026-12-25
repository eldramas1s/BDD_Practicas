CREATE OR REPLACE VIEW Hotel AS
    SELECT * FROM hotel2.Hotel1  -- Almería
    UNION ALL
    SELECT * FROM hotel4.Hotel2  -- Cádiz
    UNION ALL
    SELECT * FROM hotel3.Hotel3  -- Córdoba
    UNION ALL
    SELECT * FROM hotel4.Hotel4  -- Huelva
    UNION ALL
    SELECT * FROM hotel1.Hotel5  -- Jaén
    UNION ALL
    SELECT * FROM hotel3.Hotel6  -- Sevilla
    UNION ALL
    SELECT * FROM hotel2.Hotel7  -- Málaga
    UNION ALL
    SELECT * FROM hotel1.Hotel8; -- Granada