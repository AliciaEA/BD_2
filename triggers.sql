

-- Trigger Departamento AFTERUPDATE
create trigger TRG_DEPARTAMENTO_AFTERUPDATE
on dbo.Departamentos
after update
as
begin

	update Departamentos set updated_at	= GETDATE()
	from Departamentos d
	inner join inserted i on d.DepartamentoID = i.DepartamentoID
end

Go

-- Trigger Asignaciones (dbo) AFTERUPDATE
create trigger TRG_ASIGNACIONES_AFTERUPDATE
on dbo.Asignaciones
after update
as 
begin
	update Asignaciones set updated_at = GetDate()
	from Asignaciones a
	inner join inserted i on a.AsignacionID = i.AsignacionID
end

Go

-- Trigger Empleados AFTERUPDATE
create trigger TRG_EMPLEADOS_AFTERUPDATE
on dbo.Empleados
after update
as
begin
	update Empleados set updated_at = GetDate()
	from Empleados e
	inner join inserted i on e.EmpleadoID = i.EmpleadoID
end

update Empleados
set Salario = 2500
where EmpleadoID = 2

select * from Departamentos
select * from Proyectos
select * from dbo.Asignaciones
select * from Empleados