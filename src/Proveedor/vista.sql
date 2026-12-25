-- Como replicamos, basta con tomar cada fragmento de una de las localidades

CREATE OR REPLACE VIEW Proveedor AS
    SELECT * FROM hotel1.Proveedor1
    UNION ALL
    SELECT * FROM hotel3.Proveedor2;