Use ClubNautico;

INSERT INTO Socios (id_nie, nombre, direccion, telefono, fecha_ingreso) VALUES
('X12345678A', 'Juan Pérez', 'Calle Falsa 123', '600123456', '2020-01-15');

INSERT INTO Embarcaciones (id_matricula, nombre, tipo, dimensiones, fecha_asignacion, id_nie) VALUES
('MAT001', 'La Vela', 'Velero', '10x3 m', '2020-02-10', 'X1234567A');

INSERT INTO Zona (letra, tipo_barcos, numero_barcos, profundidad, ancho_amarres) VALUES
('A', 'Velero', 20, 5.50, 3.00);

INSERT INTO Amarres (id_numero, lectura_contador, servicios, fecha_compra, letra, id_matricula) VALUES
(101, 1000, 'SI', '2018-03-20', 'A', 'MAT001');

INSERT INTO Empleados (id_empleado, nombre, direccion, telefono, especialidad) VALUES
(1, 'Carlos Gómez', 'Calle Luna 55', '600987654', 'Mecánico');