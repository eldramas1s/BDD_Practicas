-- =========================================================================
-- CLAVES AJENAS EN HOTEL (id_director -> EmpleadoX)
-- =========================================================================
ALTER TABLE Hotel1 ADD CONSTRAINT fk_id_director1 FOREIGN KEY (id_director) REFERENCES Empleado1(id_empleado);
ALTER TABLE Hotel2 ADD CONSTRAINT fk_id_director2 FOREIGN KEY (id_director) REFERENCES Empleado2(id_empleado);
ALTER TABLE Hotel3 ADD CONSTRAINT fk_id_director3 FOREIGN KEY (id_director) REFERENCES Empleado3(id_empleado);
ALTER TABLE Hotel4 ADD CONSTRAINT fk_id_director4 FOREIGN KEY (id_director) REFERENCES Empleado4(id_empleado);
ALTER TABLE Hotel5 ADD CONSTRAINT fk_id_director5 FOREIGN KEY (id_director) REFERENCES Empleado5(id_empleado);
ALTER TABLE Hotel6 ADD CONSTRAINT fk_id_director6 FOREIGN KEY (id_director) REFERENCES Empleado6(id_empleado);
ALTER TABLE Hotel7 ADD CONSTRAINT fk_id_director7 FOREIGN KEY (id_director) REFERENCES Empleado7(id_empleado);
ALTER TABLE Hotel8 ADD CONSTRAINT fk_id_director8 FOREIGN KEY (id_director) REFERENCES Empleado8(id_empleado);