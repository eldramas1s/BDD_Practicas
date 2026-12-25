-- Estoy suponiendo que cliente esta en Hotel1
-- En hotel1 (Granada) -> referencia local
ALTER TABLE Reservar5 ADD CONSTRAINT fk_id_cliente_reservar5 FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente);
ALTER TABLE Reservar8 ADD CONSTRAINT fk_id_cliente_reservar8 FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente);

-- En hotel2 (Málaga) -> referencia remota a hotel1
ALTER TABLE Reservar1 ADD CONSTRAINT fk_id_cliente_reservar1 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);
ALTER TABLE Reservar7 ADD CONSTRAINT fk_id_cliente_reservar7 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

-- En hotel3 (Sevilla) -> referencia remota a hotel1
ALTER TABLE Reservar3 ADD CONSTRAINT fk_id_cliente_reservar3 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);
ALTER TABLE Reservar6 ADD CONSTRAINT fk_id_cliente_reservar6 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);

-- En hotel4 (Cádiz) -> referencia remota a hotel1
ALTER TABLE Reservar2 ADD CONSTRAINT fk_id_cliente_reservar2 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);
ALTER TABLE Reservar4 ADD CONSTRAINT fk_id_cliente_reservar4 FOREIGN KEY (id_cliente) REFERENCES hotel1.Cliente(id_cliente);