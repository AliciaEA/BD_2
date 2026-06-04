
-- Prueba del Trigger Proyectos
INSERT INTO dbo.Proyectos (DepartamentoID, Nombre, FechaInicio, FechaFin, Presupuesto, Estado)
VALUES (1, 'Proyecto Alfa', '2026-06-01', NULL, 50000.00, 'Activo');

UPDATE dbo.Proyectos 
SET Activo = 0
WHERE ProyectoID = 1003;

-- Prueba del Trigger Departemento
update Departamentos 
set Nombre = 'IT'
where DepartamentoID = 1

-- Prueba del Trigger Asignaciones
update Asignaciones
set RolEnProyecto = 'Analista JR'
where AsignacionID = 8