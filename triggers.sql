
INSERT INTO dbo.Proyectos (DepartamentoID, Nombre, FechaInicio, FechaFin, Presupuesto, Estado)
VALUES (1, 'Proyecto Alfa', '2026-06-01', NULL, 50000.00, 'Activo');

UPDATE dbo.Proyectos 
SET Activo = 0
WHERE ProyectoID = 1003;


-- Verificamos cómo quedó el registro recién creado
SELECT ProyectoID, Nombre, Estado, Activo, FechaCrea, FechaActualiza, FechaInactiva 
FROM dbo.Proyectos 
go

create trigger TRG_DEPARTAMENTO_AFTERUPDATE
on dbo.Departamentos
after update
as
begin

	update Departamentos set updated_at	= GETDATE()
	from Departamentos d
	inner join inserted i on d.DepartamentoID = i.DepartamentoID
end

update Departamentos 
set Nombre = 'IT'
where DepartamentoID = 1

select * from Departamentos
select * from Proyectos
select * from dbo.Asignaciones
select * from Empleados