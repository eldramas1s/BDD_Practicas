-- =========================================================================
-- PERMISOS A EJECUTAR DESDE: hotel1
-- =========================================================================

GRANT REFERENCES ON Cliente TO hotel2, hotel3, hotel4;
GRANT SELECT ON Cliente TO hotel2, hotel3, hotel4;
GRANT SELECT ON Articulo TO hotel2, hotel3, hotel4;
GRANT SELECT ON Proveedor1 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Producir1 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Hotel5 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Hotel8 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Trabajar5 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Trabajar8 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Empleado5 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Empleado8 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Reservar5 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Reservar8 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Suministrar5 TO hotel2, hotel3, hotel4;
GRANT SELECT ON Suministrar8 TO hotel2, hotel3, hotel4;

-- =========================================================================
-- PERMISOS A EJECUTAR DESDE: hotel2
-- =========================================================================

GRANT SELECT ON Hotel1 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Hotel7 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Trabajar1 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Trabajar7 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Empleado1 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Empleado7 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Reservar1 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Reservar7 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Suministrar1 TO hotel1, hotel3, hotel4;
GRANT SELECT ON Suministrar7 TO hotel1, hotel3, hotel4;

-- =========================================================================
-- PERMISOS A EJECUTAR DESDE: hotel3
-- =========================================================================
GRANT SELECT ON Proveedor2 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Producir2 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Hotel3 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Hotel6 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Trabajar3 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Trabajar6 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Empleado3 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Empleado6 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Reservar3 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Reservar6 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Suministrar3 TO hotel1, hotel2, hotel4;
GRANT SELECT ON Suministrar6 TO hotel1, hotel2, hotel4;

-- =========================================================================
-- PERMISOS A EJECUTAR DESDE: hotel4
-- =========================================================================

GRANT SELECT ON Hotel2 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Hotel4 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Trabajar2 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Trabajar4 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Empleado2 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Empleado4 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Reservar2 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Reservar4 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Suministrar2 TO hotel1, hotel2, hotel3;
GRANT SELECT ON Suministrar4 TO hotel1, hotel2, hotel3;