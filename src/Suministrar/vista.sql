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