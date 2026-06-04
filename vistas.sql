-- Vista Proyectos Asignados por Empleado

create view  VW_PROYECTOS_ASIGNADOS_EMPLEADO
as
SELECT Empleados.Nombres+' '+Empleados.Apellidos as 'Empleado', Proyectos.Nombre as Proyecto, Asignaciones.RolEnProyecto, Asignaciones.HorasAsignadas, Proyectos.FechaInicio, Proyectos.FechaFin
FROM   dbo.Asignaciones INNER JOIN
             Empleados ON Asignaciones.EmpleadoID = Empleados.EmpleadoID INNER JOIN
             Proyectos ON Asignaciones.ProyectoID = Proyectos.ProyectoID 

go


-- Vista 
Create or alter view VW_INFO_EMP_PROY_2
as
SELECT Empleados.Nombres AS Nombre_Empleado, Empleados.Apellidos AS Apellidos_Empleado, Proyectos.FechaInicio, Proyectos.Nombre AS Nombre_Proyecto, Proyectos.FechaFin, Proyectos.Presupuesto, Proyectos.Estado AS Estado_Proyecto, 
             Departamentos.Nombre AS Nombre_Departamento, Asignaciones.HorasAsignadas, Asignaciones.RolEnProyecto, Empleados.Salario AS Salario_Empleado, Empleados.Cargo AS Cargo_Empleado, 
             Empleados.FechaIngreso AS FechaIngreso_Empleado
FROM   Asignaciones INNER JOIN
             Empleados ON Asignaciones.EmpleadoID = Empleados.EmpleadoID INNER JOIN
             Departamentos ON Empleados.DepartamentoID = Departamentos.DepartamentoID INNER JOIN
             Proyectos ON Asignaciones.ProyectoID = Proyectos.ProyectoID AND Departamentos.DepartamentoID = Proyectos.DepartamentoID
             go


             -- Vista Empleados
Create View VW_EMPLEADOS
as

SELECT Empleados.Nombres + ''+Empleados.Apellidos as 'Empleado', Departamentos.Nombre as 'Departamento', 
Empleados.Cargo, Empleados.Salario
FROM   Departamentos INNER JOIN
             Empleados ON Departamentos.DepartamentoID = Empleados.DepartamentoID

go

select * from VW_EMPLEADOS