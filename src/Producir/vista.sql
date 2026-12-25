-- Como replicamos, basta con tomar cada fragmento de una de las localidades

CREATE OR REPLACE VIEW Producir AS
    SELECT * FROM hotel1.Producir1
    UNION ALL
    SELECT * FROM hotel3.Producir2;