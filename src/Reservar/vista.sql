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