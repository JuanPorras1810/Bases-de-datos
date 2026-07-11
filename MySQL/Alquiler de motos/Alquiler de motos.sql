create database alquilerMotos;
use alquilerMotos;

create table Empresa(
nitEmp varchar(15) NOT NULL,
nomEmp varchar(50) NOT NULL,
dirEmp varchar(40) NOT NULL,
telEmp varchar(10) NOT NULL,
emaEmp varchar(64) NOT NULL,
gerEmp varchar(50) NOT NULL,
primary key(nitEmp)
);
insert into Empresa(nitEmp,nomEmp,dirEmp,telEmp,emaEmp,gerEmp)
values('900123001-7','Honda','Cra 10 #20-30',6013457788,'honda@gmail.com','Carlos Gomez'),
('900123002-6','Yamaha','Calle 50 #15-22',6018765543,'yamaha@gmail.com','Laura Rios');

create table Ciudad(
conCiu int auto_increment,
nomCiu varchar(50) NOT NULL,
codPosCiu int NOT NULL,
proCiu varchar(50) NOT NULL,
numHabCiu int NOT NULL,
primary key(conCiu)
);
insert into Ciudad(nomCiu,codPosCiu,proCiu,numHabCiu)
values('Bucaramanga',680001,'Santander',623881),
('Bogotá',110111,'Cundinamarca',7800000);
select * from ciudad;

create table Agencia(
CodAge int auto_increment,
nitEmpAge varchar(15) NOT NULL,
nomAge varchar(50) NOT NULL,
dirAge varchar(40) NOT NULL,
telAge varchar(35) NOT NULL,
primary key(CodAge),
foreign key(nitEmpAge) references Empresa(nitEmp)
);
insert into Agencia(nitEmpAge,nomAge,dirAge,telAge)
values('900123001-7','Honda Centro','Cra 15 #30-20',6014456677),
('900123002-6','Yamaha Bucaramanga','Cra 27 #15-55',6076358899);

create table Vendedor(
codVen int auto_increment,
CodAgeVen int NOT NULL,
dniVen int NOT NULL,
nomVen varchar(50) NOT NULL,
apeVen varchar(50) NOT NULL,
dirVen varchar(40) NOT NULL,
telVen varchar(10) NOT NULL,
primary key(codVen),
foreign key(CodAgeVen) references Agencia(CodAge)
);
insert into Vendedor(CodAgeVen,dniVen,nomVen,apeVen,dirVen,telVen)
values(1,101223344,'Andres','Martinez','Calle 10 #22-12',3201112233),
(2,105223344,'Felipe','Castro','Cra 27 #18-20',3205556677);

create table Cliente(
codCli int auto_increment,
conCiuCli int NOT NULL,
dniCli int NOT NULL,
nomCli varchar(50) NOT NULL,
apeCli varchar(50) NOT NULL,
dirCli varchar(40) NOT NULL,
telCli varchar(10) NOT NULL,
primary key(codCli),
foreign key(conCiuCli) references Ciudad(conCiu) 
);
insert into Cliente(conCiuCli,dniCli,nomCli,apeCli,dirCli,telCli)
values(1,1023456789,'Luis','Torres','Calle 15 #30-22',3101112233),
(2,1015544332,'Ana','Lopez','Calle 70 #40-18',3104445566);

create table Garaje(
codGar int auto_increment,
conCiuGar int NOT NULL,
nomGar varchar(50) NOT NULL,
dirGar varchar(40) NOT NULL,
primary key(codGar),
foreign key(conCiuGar) references Ciudad(conCiu)
);
insert into Garaje(conCiuGar,nomGar,dirGar)
values (1,'Garaje Central','Calle 8 #20-50'),
(2,'Garaje Norte','Calle 125 #18-60');

create table Moto(
matMot varchar(7) NOT NULL,
basMot varchar(17) NOT NULL,
colMot varchar(36) NOT NULL,
marMot varchar(20) NOT NULL,
modMot varchar(20) NOT NULL,
primary key(matMot)
);
insert into Moto(matMot,basMot,colMot,marMot,modMot)
values('ABC12A','1HGCM82633A123456','Rojo','Honda','CB190'),
('XYZ34B','2HGCM82633A654321','Negro','Yamaha','FZ25');

create table Compra(
conCom int auto_increment,
matMotCom varchar(7) NOT NULL,
CodAgeCom int NOT NULL,
preCom int NOT NULL,
primary key(conCom),
foreign key(matMotCom) references Moto(matMot),
foreign key(CodAgeCom) references Agencia(CodAge)
);
insert into Compra(matMotCom,CodAgeCom,preCom)
values('ABC12A',1,8500000),
('XYZ34B',2,9000000);

create table GarajexMoto(
consGaMo int auto_increment,
matMotGaMo varchar(7) NOT NULL,
codGarGaMo int NOT NULL,
fecIniGaMo date NOT NULL,
fecFinGaMo date NOT NULL,
primary key(consGaMo),
foreign key(matMotGaMo) references Moto(matMot),
foreign key(codGarGaMo) references Garaje(codGar)
);
insert into GarajexMoto(matMotGaMo,codGarGaMo,fecIniGaMo,fecFinGaMo)
values('ABC12A',1,'2025-11-01','2025-11-10'),
('XYZ34B',2,'2025-11-05','2025-11-15');

create table Reserva(
codRes int auto_increment,
codCliRes int NOT NULL,
codVenRes int NOT NULL,
codAgeRes int NOT NULL,
matMotRes varchar(7) NOT NULL,
preRes int NOT NULl,
pagRes ENUM('si','no') NOT NULL,
fecRes date NOT NULL,
fecIniAlqRes date NOT NULL,
fecFinAlqRes date NOT NULL,
primary key(codRes),
foreign key(codCliRes) references Cliente(codCli),
foreign key(codVenRes) references Vendedor(codVen),
foreign key(codAgeRes) references Agencia(codAge),
foreign key(matMotRes) references Moto(matMot)
);
insert into Reserva(codCliRes,codVenRes,codAgeRes,matMotRes,preRes,pagRes,fecRes,fecIniAlqRes,fecFinAlqRes)
values(1,1,1,'ABC12A',120000,'si','2025-11-01','2025-11-11','2025-11-25'),
(2,2,2,'XYZ34B',130000,'no','2025-11-02','2025-11-16','2025-11-28');

