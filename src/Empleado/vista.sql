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



