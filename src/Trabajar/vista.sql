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