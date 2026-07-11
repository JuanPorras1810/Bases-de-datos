create database  Boleteria;
use Boleteria;
create table Administrador(
idAdmin int not null,
nombre varchar(150) not null,
telefono int not null,
email varchar(320) not null,
contraseña varchar(64) not null,
primary key(idAdmin)
);
insert into Administrador(idAdmin,nombre,telefono,email,contraseña) values(101233476,"Juan Carlos",301230202,"juan@gmail.com","juan123");
insert into Administrador(idAdmin,nombre,telefono,email,contraseña) values(123354890,"Camilo Torres",31835678,"camilo@gmail.com","camilo123");
select * from administrador;

create table Artista(
idArt int not null,
nombre varchar(150) not null,
telefono int not null,
email varchar(320) not null,
genMusi varchar(75) not null,
locaOrig varchar(300) not null,
primary key(idArt)
);
insert into Artista(idArt,nombre,telefono,email,genMusi,locaOrig) values(123346578,"Luiz Lopes",310234954,"camilo@gmail.com","rock","Bogota");
insert into Artista(idArt,nombre,telefono,email,genMusi,locaOrig) values(1023921032,"Jaime Garson",318230234,"jaime@gmail.com","vallenato","Bucaramanga");
select * from Artista;

create table Comprador(
idCom int not null,
nombre varchar(150) not null,
edad int not null,
telefono int not null,
email varchar(320) not null,
contraseña varchar(64) not null,
primary key(idCom)
);
insert into Comprador(idCom,nombre,edad,telefono,email,contraseña) values(11653953,"Cristian Andres",24,318340450,"cristian@gmail.com","cristian123");
insert into Comprador(idCom,nombre,edad,telefono,email,contraseña) values(103204955,"Fabian Ortis",24,314543243,"fanian@gmail.com","fabian123");
select * from Comprador;

create table regiAdmin(
consCutiAdmin int auto_increment,
idAdmin int not null,
contraseña varchar(64) not null,
fecha date not null,
horaIni time not null,
horaFin time not null,
primary key(consCutiAdmin),
foreign key(idAdmin) references Administrador(idAdmin)
);
insert into regiAdmin(idAdmin,contraseña,fecha,horaIni,horaFin) values(101233476,"juan123","2025-11-13","11:00:00", "11:40:00");
insert into regiAdmin(idAdmin,contraseña,fecha,horaIni,horaFin) values(123354890,"camilo123","2025-11-13","9:00:00", "9:30:00");
select * from regiAdmin;

create table regiComp(
consCutiComp int auto_increment,
idCom int not null,
contraseña varchar(64) not null,
fecha date not null,
horaIni time not null,
horaFin time not null,
primary key(consCutiComp),
foreign key(idCom) references Comprador(idCom)
);
insert into regiComp(idCom,contraseña,fecha,horaIni,horaFin) values(11653953,"cristian123","2025-10-24","8:00:00", "8:15:00");
insert into regiComp(idCom,contraseña,fecha,horaIni,horaFin) values(103204955,"fabian123","2025-10-30","7:00:00", "7:30:00");
select * from regiComp;

create  table Evento(
codEven int auto_increment,
idAdmin int not null,
nombre varchar(150) not null,
descripcion varchar(350) not null,
fecha date not null,
horaIni time not null,
horaFin time not null,
lugar varchar(200) not null,
primary key(codEven),
foreign key(idAdmin) references Administrador(idAdmin)
);
insert into Evento(idAdmin,nombre,descripcion,fecha,horaIni,horaFin,lugar) values(101233476,"Feria rock","ven y escucha los mejores artistas rokeros","2025-11-28","18:00:00","21:30:00","Movistar arena");
insert into Evento(idAdmin,nombre,descripcion,fecha,horaIni,horaFin,lugar) values(123354890,"Parranda vallenata","ven y escucha los mejores artistas del vallenato","2025-11-22","20:00:00","6:30:00","Cen Fer");
select * from Evento;

create  table Localidad(
codLoca int auto_increment,
codEven int not null,
tipo enum("VIP","General","Preferencial") not null,
boleDisp int not null,
valorBole int not null,
primary key(codLoca),
foreign key(codEven) references Evento(codEven)
);
insert into Localidad(CodEven,tipo,boleDisp,valorBole) values(1,"VIP",100,40000);
insert into Localidad(CodEven,tipo,boleDisp,valorBole) values(2,"General",150,35000);
select * from Localidad;

create  table ArtistaXEvento(
consCutiArtEve int auto_increment,
idArt int not null,
codEven int not null,
horaIni time not null,
horaFin time not null,
primary key(consCutiArtEve),
foreign key(idArt) references Artista(idArt),
foreign key(codEven) references Evento(codEven)
);
insert into ArtistaXEvento(idArt,codEven,horaIni,horaFin) values(123346578,1,"20:00:00","21:00:00");
insert into ArtistaXEvento(idArt,codEven,horaIni,horaFin) values(1023921032,2,"1:00:00","2:30:00");
select * from ArtistaXEvento;

create  table Compra(
codComp int auto_increment,
idCom int not null,
codEven int not null,
codLoca int not null,
cantBole int not null,
metPago varchar(200) not null,
primary key(codComp),
foreign key(idCom) references Comprador(idCom),
foreign key(codEven) references Evento(codEven),
foreign key(codLoca) references Localidad(codLoca)
);
insert into Compra(idCom,codEven,codLoca,cantBole,metPago) values(11653953,1,1,3,"PSE");
insert into Compra(idCom,codEven,codLoca,cantBole,metPago) values(103204955,2,2,1,"Transferencia");
select * from Compra;


