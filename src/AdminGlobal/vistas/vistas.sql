-- =========================================================================
-- VISTAS GLOBALES RECOPILADAS (vistas.sql general)
-- Fecha: vie 25 dic 2026 17:35:24 CET
-- =========================================================================

-- >>> VISTAS (desde ../src/Articulo/vista.sql)
-- Articulo: No es necesario


-- >>> VISTAS (desde ../src/Cliente/vista.sql)
-- Cliente: No es necesario

-- >>> VISTAS (desde ../src/Empleado/vista.sql)
CREATE OR REPLACE VIEW Empleado AS
    SELECT * FROM hotel2.Empleado1
    UNION ALL
    SELECT * FROM hotel4.Empleado2
    UNION ALL
    SELECT * FROM hotel3.Empleado3
    UNION ALL
    SELECT * FROM hotel4.Empleado4
    UNION ALL
    SELECT * FROM hotel1.Empleado5
    UNION ALL
    SELECT * FROM hotel3.Empleado6
    UNION ALL
    SELECT * FROM hotel2.Empleado7
    UNION ALL
    SELECT * FROM hotel1.Empleado8;





-- >>> VISTAS (desde ../src/Hotel/vista.sql)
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

-- >>> VISTAS (desde ../src/Producir/vista.sql)
-- Como replicamos, basta con tomar cada fragmento de una de las localidades

CREATE OR REPLACE VIEW Producir AS
    SELECT * FROM hotel1.Producir1
    UNION ALL
    SELECT * FROM hotel3.Producir2;

-- >>> VISTAS (desde ../src/Proveedor/vista.sql)
-- Como replicamos, basta con tomar cada fragmento de una de las localidades

CREATE OR REPLACE VIEW Proveedor AS
    SELECT * FROM hotel1.Proveedor1
    UNION ALL
    SELECT * FROM hotel3.Proveedor2;

-- >>> VISTAS (desde ../src/Reservar/vista.sql)
CREATE OR REPLACE VIEW Reservar AS
    SELECT * FROM hotel2.Reservar1
    UNION ALL
    SELECT * FROM hotel4.Reservar2
    UNION ALL
    SELECT * FROM hotel3.Reservar3
    UNION ALL
    SELECT * FROM hotel4.Reservar4
    UNION ALL
    SELECT * FROM hotel1.Reservar5
    UNION ALL
    SELECT * FROM hotel3.Reservar6
    UNION ALL
    SELECT * FROM hotel2.Reservar7
    UNION ALL
    SELECT * FROM hotel1.Reservar8;

-- >>> VISTAS (desde ../src/Suministrar/vista.sql)
CREATE OR REPLACE VIEW Suministrar AS
    SELECT * FROM hotel2.Suministrar1
    UNION ALL
    SELECT * FROM hotel4.Suministrar2
    UNION ALL
    SELECT * FROM hotel3.Suministrar3
    UNION ALL
    SELECT * FROM hotel4.Suministrar4
    UNION ALL
    SELECT * FROM hotel1.Suministrar5
    UNION ALL
    SELECT * FROM hotel3.Suministrar6
    UNION ALL
    SELECT * FROM hotel2.Suministrar7
    UNION ALL
    SELECT * FROM hotel1.Suministrar8;

-- >>> VISTAS (desde ../src/Trabajar/vista.sql)
CREATE OR REPLACE VIEW Trabajar AS
    SELECT * FROM hotel2.Trabajar1
    UNION ALL
    SELECT * FROM hotel4.Trabajar2
    UNION ALL
    SELECT * FROM hotel3.Trabajar3
    UNION ALL
    SELECT * FROM hotel4.Trabajar4
    UNION ALL
    SELECT * FROM hotel1.Trabajar5
    UNION ALL
    SELECT * FROM hotel3.Trabajar6
    UNION ALL
    SELECT * FROM hotel2.Trabajar7
    UNION ALL
    SELECT * FROM hotel1.Trabajar8;

