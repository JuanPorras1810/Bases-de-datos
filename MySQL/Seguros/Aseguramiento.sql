create database Aseguramiento;
use Aseguramiento;

create table Compania(
nitCompania varchar(11) NOT NULL,
nomCompania varchar(30) NOT NULL,
fecFunCompania date NOT NULL,
repLegCompania varchar(100) NOT NULL,
primary key(nitCompania)
);
insert into Compania(nitCompania,nomCompania,fecFunCompania,repLegCompania)
values('800890890-2','Seguros Atlantico','1998-01-01','Carlos Lopez'),
('899999999-1','Aseguradora Rojas','1991-01-01','Luiz fernando Rojas'),
('899999999-5','Seguros del Estadio','2001-01-01','Maria Margarita Perez');
select * from Compania;

create table TipoAutomotor(
conTipoAutomotor int auto_increment,
nomAutomotor varchar(30) NOT NULL,
primary key(conTipoAutomotor)
);
insert into TipoAutomotor(nomAutomotor)
values('Automoviles'),
('Camperos'),
('Camiones');
select * from TipoAutomotor;

create table Automotor(
plaAutomotor varchar(6) NOT NULL,
tipAutomotor int NOT NULL,
marAutomotor varchar(30) NOT NULL,
modAutomotor int NOT NULL,
numPasAutomotor int NOT NULL,
cilAutomotor int NOT NULL,
numChaAutomotor varchar(20) NOT NULL,
primary key(plaAutomotor),
foreign key(tipAutomotor) references TipoAutomotor(conTipoAutomotor)
);
insert into Automotor(plaAutomotor,tipAutomotor,marAutomotor,modAutomotor,numPasAutomotor,cilAutomotor,numChaAutomotor)
values('FLL420',1,'chevrolet corsa',2003,5,1400,'wywzzz167kk009d25'),
('DKZ820',1,'renault stepway',2008,5,1600,'wywwzz157kk009d45'),
('KJQ920',2,'kia sportage',2009,7,2000,'wywzzz157kk009d25');
select * from Automotor;

create table Aseguramiento(
codAseguramiento int auto_increment,
plaAseguramiento varchar(6) NOT NULL,
fecIniAseguramiento date NOT NULL,
fecFinAseguramiento date NOT NULL,
valAseAseguramiento int NOT NULL,
estAseguramiento varchar(7) NOT NULL,
costAseguramiento int NOT NULL,
primary key(codAseguramiento),
foreign key(plaAseguramiento) references Automotor(plaAutomotor)
);
insert into Aseguramiento(plaAseguramiento,fecIniAseguramiento,fecFinAseguramiento,valAseAseguramiento,estAseguramiento,costAseguramiento)
values('FLL420','2023-09-30','2024-09-30',30000000,'Vigente',500000),
('DKZ820','2023-09-27','2024-09-27',35000000,'Vigente',600000),
('KJQ920','2023-09-28','2024-09-28',50000000,'Vencido',800000);
select * from Aseguramiento;

create table Incidente(
codIncidente int auto_increment,
plaIncidente varchar(6),
fecIncidente date NOT NULL,
lugIncidente varchar(40) NOT NULL,
canHerIncidente int NOT NULL,
canFatIncidente int NOT NULL,
canAutInvIncidente int NOT NULL,
primary key(codIncidente),
foreign key(plaIncidente) references Automotor(plaAutomotor)
);
insert into Incidente(plaIncidente,fecIncidente,lugIncidente,canHerIncidente,canFatIncidente,canAutInvIncidente)
values('DKZ820','2023-09-30','Bucaramanga',0,0,2),
('FLL420','2023-09-30','Giron',1,0,1),
('FLL420','2023-09-28','Bucaramanga',1,0,2);
select * from Incidente;


-- Consultas

-- 1
select *
from Compania
where fecFunCompania>='1991-01-01' 
and fecFunCompania<='1998-01-01';

-- 2
select aut.plaAutomotor, aut.modAutomotor, aut.numPasAutomotor, aut.cilAutomotor, aut.marAutomotor,
ase.costAseguramiento , ase.valAseAseguramiento, ase.fecFinAseguramiento
from Automotor aut, Aseguramiento ase
where aut.plaAutomotor=ase.plaAseguramiento
and ase.fecFinAseguramiento>='2023-10-01'
and ase.fecFinAseguramiento<='2023-10-31';

select aut.plaAutomotor, aut.modAutomotor, aut.numPasAutomotor, aut.cilAutomotor, aut.marAutomotor,
ase.costAseguramiento , ase.valAseAseguramiento, ase.fecFinAseguramiento
from Automotor aut, Aseguramiento ase
where aut.plaAutomotor=ase.plaAseguramiento
and ase.fecFinAseguramiento>='2024-09-01'
and ase.fecFinAseguramiento<='2024-09-27';

-- 3
select inc.*,
ase.codAseguramiento, ase.fecIniAseguramiento, ase.valAseAseguramiento, ase.costAseguramiento
from Incidente inc, Aseguramiento ase, Automotor aut
where aut.plaAutomotor= inc.plaIncidente
and aut.plaAutomotor=ase.plaAseguramiento
and inc.fecIncidente='2023-11-30';

select inc.*,
ase.codAseguramiento, ase.fecIniAseguramiento, ase.valAseAseguramiento, ase.costAseguramiento
from Incidente inc, Aseguramiento ase, Automotor aut
where aut.plaAutomotor= inc.plaIncidente
and aut.plaAutomotor=ase.plaAseguramiento
and inc.fecIncidente='2023-09-30';

-- 4
select aut.plaAutomotor,
ase.fecIniAseguramiento,ase.costAseguramiento, ase.estAseguramiento, ase.valAseAseguramiento
from Automotor aut, Aseguramiento ase, Incidente inc
where aut.plaAutomotor=inc.plaIncidente
and aut.plaAutomotor=ase.plaAseguramiento
and inc.canHerIncidente=1;

-- 5
select *
from Aseguramiento
order by costAseguramiento desc limit 1;

-- 6
select ase.estAseguramiento, ase.valAseAseguramiento 
from Automotor aut, Aseguramiento ase, Incidente inc
where aut.plaAutomotor=inc.plaIncidente
and aut.plaAutomotor=ase.plaAseguramiento
order by inc.canAutInvIncidente limit 1;

-- 7
select aut.plaAutomotor, 
inc.fecIncidente, inc.lugIncidente, inc.canHerIncidente,
ase.fecFinAseguramiento, ase.valAseAseguramiento
from Automotor aut, Incidente inc, Aseguramiento ase
where aut.plaAutomotor=inc.plaIncidente
and aut.plaAutomotor=ase.plaAseguramiento
and aut.plaAutomotor='FLL420';

-- 8 
select *
from Compania
where nitCompania='899999999-5';

-- 9
select ase.codAseguramiento, ase.fecIniAseguramiento, ase.fecFinAseguramiento, ase.valAseAseguramiento, ase.estAseguramiento, ase.costAseguramiento,
aut.*
from Automotor aut, Aseguramiento ase
where aut.plaAutomotor=ase.plaAseguramiento
order by ase.costAseguramiento desc limit 1 ;

-- 10
select aut.plaAutomotor, aut.marAutomotor, aut.modAutomotor, aut.cilAutomotor,
ase.fecIniAseguramiento, ase.fecFinAseguramiento, ase.estAseguramiento
from Automotor aut, Aseguramiento ase
where aut.plaAutomotor=ase.plaAseguramiento
and aut.tipAutomotor=1;
