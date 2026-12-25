-- =========================================================================
-- CLAVES AJENAS EN TRABAJAR (id_empleado -> EmpleadoX)
-- =========================================================================
ALTER TABLE Trabajar1 ADD CONSTRAINT fk_id_empleado_trabajar1 FOREIGN KEY (id_empleado) REFERENCES Empleado1(id_empleado);
ALTER TABLE Trabajar2 ADD CONSTRAINT fk_id_empleado_trabajar2 FOREIGN KEY (id_empleado) REFERENCES Empleado2(id_empleado);
ALTER TABLE Trabajar3 ADD CONSTRAINT fk_id_empleado_trabajar3 FOREIGN KEY (id_empleado) REFERENCES Empleado3(id_empleado);
ALTER TABLE Trabajar4 ADD CONSTRAINT fk_id_empleado_trabajar4 FOREIGN KEY (id_empleado) REFERENCES Empleado4(id_empleado);
ALTER TABLE Trabajar5 ADD CONSTRAINT fk_id_empleado_trabajar5 FOREIGN KEY (id_empleado) REFERENCES Empleado5(id_empleado);
ALTER TABLE Trabajar6 ADD CONSTRAINT fk_id_empleado_trabajar6 FOREIGN KEY (id_empleado) REFERENCES Empleado6(id_empleado);
ALTER TABLE Trabajar7 ADD CONSTRAINT fk_id_empleado_trabajar7 FOREIGN KEY (id_empleado) REFERENCES Empleado7(id_empleado);
ALTER TABLE Trabajar8 ADD CONSTRAINT fk_id_empleado_trabajar8 FOREIGN KEY (id_empleado) REFERENCES Empleado8(id_empleado);