create database  laboratorioSQL;
use laboratorioSQL;

create table profesor(
docProfesor varchar(11) NOT NULL,
nomProfesor varchar(30) NOT NULL,
apeProfesor varchar(30) NOT NULL,
catProfesor	int NOT NULL,
salProfesor	int NOT NULL,
primary key(docProfesor)
);
insert into profesor(docProfesor,nomProfesor,apeProfesor,catProfesor,salProfesor)
values(63502720,'Martha','Rojas',2,690000),
(91216904,'Carlos','Perez',3,950000),
(13826789,'Marcos','Angarita',1,550000),
(1098765789,'Alejandra','Torres',4,1100000);

create table curso(
codCurso int auto_increment,
nomCurso varchar(100) NOT NULL,
horCurso int NOT NULL,	 
valCurso int NOT NULL,
primary key(codCurso) 
);
insert into curso(nomCurso,horCurso,valCurso)
values('Fundamentos de Bases de datos',40,'500000'),
('Fundamentos de SQL',20,700000),
('Manejo de Mysql',45,550000),
('Fundamentals of Oracle',60,3000000);

create table estudiante(
docEstudiante varchar(11) NOT NULL,
nomEstudiante varchar(30) NOT NULL,
apeEstudiante varchar(30) NOT NULL,
edaEstudiante int NOT NULL, 
primary key(docEstudiante)
);
insert into estudiante(docEstudiante,nomEstudiante,apeEstudiante,edaEstudiante)
values(63502730,'Maria','Perez',23),
(91245678,'Carlos Jose','Lopez',25),
(1098098097,'Jonatan','Ardila',17),
(1098765688,'Carlos','Martinez',19);

create table estudiantexCurso(
conEstudiantexCurso int auto_increment,
codCurEstudiantexCurso int NOT NULL,
docEstEstudiantexCurso varchar(11) NOT NULL,
fecIniEstudiantexCurso date NOT NULL,
primary key(conEstudiantexCurso),
foreign key(codCurEstudiantexCurso) references curso(codCurso),
foreign key(docEstEstudiantexCurso) references estudiante(docEstudiante)
);
insert into estudiantexCurso(codCurEstudiantexCurso,docEstEstudiantexCurso,fecIniEstudiantexCurso)
values(1,1098765688,'2023-01-02'),
(2,63502730,'2023-03-01'),
(3,1098098097,'2023-02-01'),
(3,63502730,'2023-04-01');

create table profesorxCurso(
conProfesorxcurso int auto_increment,
codCurProfesorxcurso int NOT NULL,
docProfProfesorxcurso varchar(11) NOT NULL,
fecIniProfesorxcurso date NOT NULL,
fecFinProfesorxcurso date NOT NULL,
jorProfesorxcurso varchar(2) NOT NULL,
primary key(conProfesorxcurso),
foreign key(codCurProfesorxcurso) references curso(codCurso),
foreign key(docProfProfesorxcurso) references profesor(docProfesor)
);
insert into profesorxCurso(codCurProfesorxcurso,docProfProfesorxcurso,fecIniProfesorxcurso,fecFinProfesorxcurso,jorProfesorxcurso) 
values(1,91216904,'2023-08-13','2023-08-30','AM'),
(2,13826789,'2023-06-02','2023-06-15','AM'),
(2,13826789,'2023-06-02','2023-06-15','PM'),
(3,1098765789,'2023-12-04','2023-12-26','AM');

create table Cliente(
idCliente varchar(11) NOT NULL,
nomCliente varchar(30) NOT NULL,
apeCliente varchar(30) NOT NULL,
dirCliente	varchar(100) NOT NULL,
depCliente varchar(20) NOT NULL,
mesCumCliente varchar(10) NOT NULL,
primary key(idCliente)
);
insert into Cliente(idCliente,nomCliente,apeCliente,dirCliente,depCliente,mesCumCliente)
values(63502718,'Maritza','Rojas','Calle 34 No. 14-45','Santander','Abril'),
(13890234,'Roger','Ariza','Cra 30 No. 13-45','Antioquia','Junio'),
(77191956,'Juan Carlos','Arenales','Diagonal 23 No. 12-34 apto 101','Valle','Marzo'),
(1098765789,'Catalina','Zapata','Av el Libertador No. 30-14','Cauca','Marzo');

create table Articulo(
idArticulo int auto_increment,
titArticulo	varchar(100) NOT NULL,
autArticulo varchar(100) NOT NULL,
ediArticulo varchar(30) NOT NULL,
preArticulo int NOT NULL,
primary key(idArticulo)
);
insert into Articulo(titArticulo,autArticulo,ediArticulo,preArticulo)
values('Redes cisco','Ernesto Arigasello','Alfaomega – Rama',60000),
('Facebook y twtter para adultos','Veloso Claudio','Alfaomega',52000),
('Creación de un portal con php y mysql','Jacobo Pavon puertas','Alfaomega – Rama',40000),
('Administracion de sistemas operativos','Julio Gomez Lopez','Alfaomega – Rama',55000);

create table Pedido(
idPedido int auto_increment,	 
idCliPedido varchar(11) NOT NULL,
fecPedido date NOT NULL,	 
valPedido int NOT NULL,  	 
primary key(idPedido),
foreign key(idCliPedido) references Cliente(idCliente)
);
insert into Pedido(idCliPedido,fecPedido,valPedido)
values(63502718,'2023-02-25',120000),
(77191956,'2023-04-30',55000),
(63502718,'2023-12-10',260000),
(1098765789,'2023-02-25',1800000);

create table ArticuloxPedido(
conArticuloxPedido int auto_increment,
idPedArticuloxPedido int NOT NULL,
idArtArticuloxPedido int NOT NULL,
canArticuloxPedido int NOT NULL,
valVenArticuloxPedido int NOT NULL,
primary key(conArticuloxPedido),
foreign key(idPedArticuloxPedido) references Pedido(idPedido),
foreign key(idArtArticuloxPedido) references Articulo(idArticulo)
);
insert into ArticuloxPedido(idPedArticuloxPedido,idArtArticuloxPedido,canArticuloxPedido,valVenArticuloxPedido)
values(1,1,1,65000),
(1,2,1,55000),
(2,4,1,55000),
(3,3,6,43333);

-- consultas
 
select catProfesor as Categoria, docProfesor as Documento, nomProfesor as Nombre, apeProfesor as Apellido, salProfesor as Salario
from profesor
order by catProfesor;

select codCurso as Codigo, nomCurso as Nombre, valCurso as Valor
from curso
where valCurso>500000;

select count(docEstudiante) as 'Cantidad estudiantes'
from estudiante
where edaEstudiante>22;

select est.docEstudiante as Documento, est.nomEstudiante as Nombre,
cur.nomCurso as Curso, cur.horCurso as Horas, cur.valCurso as Valor,
esxcu.fecIniEstudiantexCurso as 'Fecha inicio'
from estudiante est, curso cur,estudiantexCurso esxcu
where est.docEstudiante=esxcu.docEstEstudiantexCurso 
and cur.codCurso=esxcu.codCurEstudiantexCurso
and esxcu.fecIniEstudiantexCurso='2023-01-02';

select avg(valCurso) as 'Valor promedio curso'
from curso
where horCurso>40;
 
select docProfesor as Documento, nomProfesor as Nombre, apeProfesor as Apellido, catProfesor as Categoria, salProfesor as Salario 
from profesor
where salProfesor>=500000 
and salProfesor<=700000;

select avg(salProfesor) as 'Sueldo promedio profesor'
from profesor
where catProfesor=1;

select nomEstudiante as Nombre, edaEstudiante as Edad
from estudiante
order by edaEstudiante limit 1;

select codCurso as Codigo, nomCurso as Nombre, horCurso as Horas, valCurso as Valor
from curso
order by valCurso;

select nomProfesor as 'Profesor con menor sueldo'
from profesor
order by salProfesor limit 1;

select cli.nomCliente as Nombre, cli.apeCliente as Apellido, cli.dirCliente as Direccion,
ped.fecPedido as Fecha 
from Cliente cli,Pedido ped
where cli.idCliente=ped.idCliPedido
and ped.fecPedido='2023-02-25';

select arxped.conArticuloxPedido as Consecutivo,arxped.canArticuloxPedido as Cantidad, arxped.valVenArticuloxPedido as Valor,
art.titArticulo as Articulo
from ArticuloxPedido arxped, Articulo art
where art.idArticulo=arxped.idArtArticuloxPedido;

select idCliente as Documento, nomCliente as Nombre, apeCliente as Apellido, mesCumCliente as 'Mes Cumpleaños'
from Cliente
where mesCumCliente='Marzo';

select ped.idPedido as Id, ped.idCliPedido as Documento, ped.fecPedido as Fecha, ped.valPedido as Valor, 
cli.nomCliente as Nombre ,cli.dirCliente as Direccion,
art.titArticulo as Articulo, art.preArticulo as Precio
from ArticuloxPedido arxpe,Pedido ped,Cliente cli,Articulo art
where cli.idCliente=ped.idCliPedido
and ped.idPedido=arxpe.idPedArticuloxPedido
and art.idArticulo=arxpe.idArtArticuloxPedido
and ped.idPedido=1;

select cli.nomCliente as Nombre,
ped.fecPedido as Fecha, ped.valPedido as Valor
from Cliente cli,Pedido ped
where cli.idCliente=ped.idCliPedido
order by valPedido desc limit 1;

select ediArticulo as Editorial, count(ediArticulo) as 'Cantidad de articulos'
from Articulo
group by ediArticulo;

select arxpe.conArticuloxPedido as Consecutivo, arxpe.valVenArticuloxPedido as Valor, arxpe.canArticuloxPedido as Cantidad,
art.titArticulo as Articulo
from ArticuloxPedido arxpe, Articulo art
where art.idArticulo=arxpe.idArtArticuloxPedido;

select apeCliente as Apellido, nomCliente as Nombre, idCliente as Documento
from Cliente
order by apeCliente;

select autArticulo as Autor, titArticulo as 'Titulo articulo', idArticulo as 'Id articulo'
from Articulo
order by autArticulo;

select cli.nomCliente as Nombre, cli.dirCliente as Direccion,
ped.idPedido as 'Id pedido',
arxpe.canArticuloxPedido as Cantidad
from Cliente cli,Pedido ped,ArticuloxPedido arxpe,Articulo art
where cli.idCliente=ped.idCliPedido
and ped.idPedido=arxpe.idPedArticuloxPedido
and art.idArticulo=arxpe.idArtArticuloxPedido
and art.idArticulo=2;


