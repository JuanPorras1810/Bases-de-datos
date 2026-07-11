create database citas;
use citas; 

create table Paciente(
PacIdentificacion char(10) NOT NULL,
PacNombres varchar(50) NOT NULL,
PacApellidos varchar(50) NOT NULL,
PacFechaNacimiento date NOT NULL,
PacSexo ENUM('M','F') NOT NULL,
primary key(PacIdentificacion)
);
insert into Paciente(PacIdentificacion,PacNombres,PacApellidos,PacFechaNacimiento,PacSexo)
values('77191950','Carlos Jose','Arias Jose','1980-04-12','M');

insert into Paciente(PacIdentificacion,PacNombres,PacApellidos,PacFechaNacimiento,PacSexo)
values('37821203','Mari Fernanda','Rodriguez Perez','1970-07-28','F');

insert into Paciente(PacIdentificacion,PacNombres,PacApellidos,PacFechaNacimiento,PacSexo)
values('63502720','Maria Carolina','Rojas Perez','1980-04-12','F');

insert into Paciente(PacIdentificacion,PacNombres,PacApellidos,PacFechaNacimiento,PacSexo)
values('1098765678','Carolina','Rojas Zabala','1984-06-28','F'),
('63502730','María Alejandra','Torres Cañas','1972-07-15','F'),
('37821200','Evelia','Arias Mendoza','1970-03-25','F');

create table Medico(
MedIdentificacion char(10) NOT NULL,
MedNombres varchar(50) NOT NULL,
MedApellidos varchar(50) NOT NULL,
primary key(MedIdentificacion)
);
insert into Medico(MedIdentificacion,MedNombres,medApellidos)
values('1111111111','Reinaldo','Rojas'),('91290102','Oswaldo','Arenas');

create table Consultorio(
ConNumero int NOT NULL,
ConNombres varchar(50) NOT NULL,
primary key(ConNumero)
); 
insert into Consultorio(ConNumero,ConNombres) 
values(1,'Laboratorio Dental'),(2,'Consultorio 1'),(3,'Toma de muestras');

create table Tratamiento(
TraNumero int,
TraPaciente char(10) NOT NULL,
TraFechaAsignado date NOT NULL,
Descripcion text NOT NULL,
TraFechaInicio varchar(10) NOT NULL,
TraObservaciones text NOT NULL,
TraTemporal varchar(2),
primary key(TraNumero),
foreign key(TraPaciente) references Paciente(PacIdentificacion)
);
alter table Tratamiento modify column TraNumero
int NOT NULL auto_increment;

alter table Tratamiento change column Descripcion TraDescripcion
text NOT NULL;

alter table Tratamiento modify column TraFechaInicio
date NOT NULL;

alter table Tratamiento
add column TraFechaFin date NOT NULL after TraFechaInicio;

alter table Tratamiento drop column TraTemporal;

insert into Tratamiento(TraFechaAsignado,TraDescripcion,TraFechaInicio,TraFechaFin,TraObservaciones,TraPaciente)
values('2012-08-17','Blanqueamiento Dental','2012-08-21','2012-09-21','La paciente es diabetica','37821203'),
('2012-08-17','Diseño de sonrisa','2012-08-21','2012-09-21','La paciente sufre del corazon','63502720');

create table Cita(
CitNumero int auto_increment,
CitPaciente char(10) NOT NULL,
CitMedico char(10) NOT NULL,
CitConsultorio int NOT NULL,
CitFecha date NOT NULL,
CitHora varchar(10) NOT NULL,
CitEstado ENUM('Asignada','Cumplida') DEFAULT "Asignada" NOT NULL,
CitObservaciones text NOT NULL,
primary key(CitNumero),
foreign key(CitPaciente) references Paciente(PacIdentificacion),
foreign key(CitMedico) references Medico(MedIdentificacion),
foreign key(CitConsultorio) references Consultorio(ConNumero)
);
insert into cita(CitPaciente,CitMedico,CitConsultorio,CitFecha,CitHora,CitEstado,CitObservaciones)
values('77191950','1111111111',1,'2012-08-23','9:10','Asignada','El paciente tiene problemas cardiacos'),
('37821203','91290102',2,'2012-09-26','14:30','Asignada','El paciente sufre de problemas respiratorios'); 

/*consultas*/

select * from Paciente;

select PacIdentificacion, PacNombres, PacApellidos
from Paciente;

select * from Consultorio;

select * from Medico;

Select MedIdentificacion, MedNombres, MedApellidos
from medico;

select MedIdentificacion as Identificacion,MedNombres as Nombre,MedApellidos as Apellidos
from medico;

select PacNombres, PacApellidos, Pacsexo
from paciente
where Pacsexo='F';

select PacNombres, PacApellidos, Pacsexo
from paciente
where Pacsexo='M';

select * from paciente
where PacIdentificacion=37821200;

select PacNombres, PacApellidos
from paciente
order by PacNombres;

select PacNombres, PacApellidos
from paciente
order by PacApellidos;

select * from paciente
Order by PacIdentificacion asc;

select tra.*, pac.PacNombres, pac.PacApellidos
from tratamiento tra, paciente pac
where pac.PacIdentificacion = tra.Trapaciente;

select pac.PacNombres, pac.PacApellidos, tra.*
from tratamiento tra, paciente pac
where pac.PacIdentificacion = tra.Trapaciente;

select pac.PacNombres, pac.PacApellidos, tra.*
from tratamiento tra, paciente pac
where pac.PacIdentificacion = tra.Trapaciente and tra.TraPaciente= 37821203;

select pac.PacIdentificacion, pac.PacNombres,pac.PacApellidos, tra.TraFechaAsignado, tra.TraFechaInicio,tra.TraFechaFin
from tratamiento tra, paciente pac
where pac.PacIdentificacion = tra.Trapaciente and tra.TraDescripcion ='Blanqueamiento Dental';

select pac.PacIdentificacion, pac.PacNombres,
pac.PacApellidos, tra.TraDescripcion, tra.TraObservaciones
from tratamiento tra, paciente pac
where pac.PacIdentificacion = tra.Trapaciente and
tra.TraFechaAsignado ='2012-08-17';








