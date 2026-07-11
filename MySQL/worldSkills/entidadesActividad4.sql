create database SQLActividad4;
use SQLActividad4;

create table Hotel(
hotel_nit int NOT NULL,
hotel_nom varchar(50) NOT NULL,
hotel_dir varchar(100) NOT NULL,
hotel_tel varchar(12) NOT NULL,
primary key(hotel_nit)
);
insert into Hotel(hotel_nit,hotel_nom,hotel_dir,hotel_tel) values(1,"El gran Marquez","Calle 50 carrera 23",6454545);

create table Delegacion(
dele_id int auto_increment,
dele_nombre varchar(45) NOT NULL,
primary key(dele_id)
);
insert into Delegacion(dele_nombre) values("C.S.E.T");

create table Habilidad(
hab_id int auto_increment,
hab_nombre varchar(45) NOT NULL,
primary key(hab_id)
);
insert into Habilidad(hab_nombre) values("Bases de Datos");
insert into Habilidad(hab_nombre) values("Diseño WEB");

create table Vehiculo(
veh_placa varchar(7) NOT NULL,
veh_marca varchar(10) NOT NULL,
veh_modelo int NOT NULL,
veh_descrip varchar(45) NOT NULL,
veh_numpasaj int NOT NULL,
veh_valorpasa int NOT NULL,
primary key(veh_placa)
);
insert into Vehiculo(veh_placa,veh_marca,veh_modelo,veh_descrip,veh_numpasaj,veh_valorpasa) values("123-BND","Mazda",2013,"Colectivos",15,2000);

create table Ruta(
ruta_id int auto_increment,
ruta_nomb varchar(45) NOT NULL,
ruta_salida varchar(45) NOT NULL,
ruta_destino varchar(45) NOT NULL,
primary key(ruta_id)
);
insert into Ruta(ruta_nomb,ruta_salida,ruta_destino) values("Marquez-Financiero","El gran Marquez","Centro Gestión Financiera");
insert into Ruta(ruta_nomb,ruta_salida,ruta_destino) values("Financiero-Marquez","Centro Gestión Financiera","El gran Marquez");

create table Habitacion(
hab_num int NOT NULL,
hab_hotnit int NOT NULL,
hab_nuncama int NOT NULL,
hab_valcama int NOT NULL,
primary key(hab_num),
foreign key(hab_hotnit) references Hotel(hotel_nit)
);
insert into Habitacion(hab_num,hab_hotnit,hab_nuncama,hab_valcama) values(101,1,3,50000);
insert into Habitacion(hab_num,hab_hotnit,hab_nuncama,hab_valcama) values(102,1,3,50000);

create table productoxHabitacion(
prodhab_id int auto_increment,
prodhab_habnum int NOT NULL,
prodhab_nombre varchar(45) NOT NULL,
prodhab_cant int NOT NULL,
prodhab_valor int NOT NULL,
primary key(prodhab_id),
foreign key(prodhab_habnum) references Habitacion(hab_num)
);
insert into productoxHabitacion(prodhab_nombre,prodhab_cant,prodhab_valor,prodhab_habnum) values("Galletas Festival",5,1500,101);
insert into productoxHabitacion(prodhab_nombre,prodhab_cant,prodhab_valor,prodhab_habnum) values("Coca-cola",7,1500,102);

create table Participante(
part_id int NOT NULL,
part_deleid int NOT NULL,
part_habid int NOT NULL,
part_nom varchar(45) NOT NULL,
part_ape varchar(45) NOT NULL,
part_fecnac date NOT NULL,
part_gene varchar(1) NOT NULL,
part_tele varchar(10) NOT NULL,
Part_ema varchar(45) NOT NULL,
part_rol varchar (15) NOT NULL,
primary key(part_id),
foreign key(part_deleid) references Delegacion(dele_id),
foreign key(part_habid) references Habilidad(hab_id)
);
insert into Participante(part_id,part_deleid,part_habid,part_nom,part_ape,part_fecnac,part_gene,part_tele,Part_ema,part_rol) values(1098754322,1,1,"Pedro","Rojas","1996-05-13","M",3003456789,"pr@misena.edu.co","Competidor");
insert into Participante(part_id,part_deleid,part_habid,part_nom,part_ape,part_fecnac,part_gene,part_tele,Part_ema,part_rol) values(1098754334,1,2,"Rosa","Perez","1998-05-13","F",3003456789,"rp@misena.edu.co","Experto");

create table Registro(
reg_id int auto_increment,
reg_partid int NOT NULL,
reg_habinum int NOT NULL,
reg_fecha date NOT NULL,
primary key(reg_id),
foreign key(reg_partid) references Participante(part_id),
foreign key(reg_habinum) references Habitacion(hab_num)
);
insert into Registro(reg_partid,reg_habinum,reg_fecha) values(1098754322,101,"2023-09-23");
insert into Registro(reg_partid,reg_habinum,reg_fecha) values(1098754334,102,"2023-09-23");

create table Recorrido(
reco_id int auto_increment,
reco_vehplac varchar(7) NOT NULL,
reco_rutid int NOT NULL,
reco_fecha date NOT NULL,
primary key(reco_id),
foreign key(reco_vehplac) references Vehiculo(veh_placa),
foreign key(reco_rutid) references Ruta(ruta_id)
);
insert into Recorrido(reco_vehplac,reco_rutid,reco_fecha) values("123-BND",1,"2023-09-23");
insert into Recorrido(reco_vehplac,reco_rutid,reco_fecha) values("123-BND",2,"2023-09-23");

create table Servicio(
serv_id int auto_increment,
serv_recoid int NOT NULL,
serv_partid int NOT NULL,
primary key(serv_id),
foreign key(serv_recoid) references Recorrido(reco_id),
foreign key(serv_partid) references Participante(part_id)
);
insert into Servicio(serv_recoid,serv_partid) values(1,1098754322);
insert into Servicio(serv_recoid,serv_partid) values(2,1098754334);

create table Consumo(
cons_id int auto_increment,
cons_deleid int NOT NULL,
cons_habnum int NOT NULL,
cons_prodid int NOT NULL,
cons_cant int NOT NULL,
cons_valor int NOT NULL,
cons_fecha date NOT NULL,
cons_hora varchar(5) NOT NULL,
primary key(cons_id),
foreign key(cons_deleid) references Delegacion(dele_id),
foreign key(cons_habnum) references Habitacion(hab_num),
foreign key(cons_prodid) references productoxHabitacion(prodhab_id)
);
insert into Consumo(cons_deleid,cons_habnum,cons_prodid,cons_cant,cons_valor,cons_fecha,cons_hora) values(1,101,1,2,3000,"2023-09-24","19:00");
insert into Consumo(cons_deleid,cons_habnum,cons_prodid,cons_cant,cons_valor,cons_fecha,cons_hora) values(1,102,2,4,6000,"2023-09-25","20:00");

-- Consultas

-- 1
select prodhab_nombre as Nombre,
concat(
upper(Left(prodhab_nombre,1 )),
substring(prodhab_nombre, 2, length(prodhab_nombre) - 2),
upper(right(prodhab_nombre,1 )) 
) as 'Primera y ultima letra en mayuscula'
from productoxhabitacion;

-- 2
select part_deleid as Delegacion, count(*) as cantidadParticipantes
from Participante
where part_rol='Experto'
and part_gene='F'
group  by part_deleid;

-- 3
select veh.veh_placa, veh.veh_marca, veh.veh_modelo,
rut.*
from Vehiculo veh, ruta rut, Recorrido rec
where veh.veh_placa=rec.reco_vehplac
and rut.ruta_id=rec.reco_rutid
and rut.ruta_id='1';

-- 4 
select sum(con.cons_cant) as cantidad, pro.prodhab_nombre, del.dele_nombre, hab.hab_num, habi.hab_nombre
from productoxhabitacion pro, Habitacion hab,  Delegacion del, Consumo con, Participante par, Habilidad habi, Registro reg
where pro.prodhab_id=con.cons_prodid
and del.dele_id=con.cons_deleid
and hab.hab_num=con.cons_habnum
and hab.hab_num=reg.reg_habinum
and par.part_id=reg.reg_partid
and del.dele_id=par.part_deleid
and habi.hab_id=par.part_habid
and del.dele_nombre='C.S.E.T'
and habi.hab_nombre='Bases de Datos'
group by pro.prodhab_nombre, del.dele_nombre, hab.hab_num, habi.hab_nombre
order by cantidad desc limit 1;

-- 5 
select hab.hab_num, par.part_id, par.part_nom
from Habitacion hab, Participante par, Registro reg, Delegacion del
where hab.hab_num=reg.reg_habinum
and par.part_id=reg.reg_partid
and par.part_rol='Experto'
and del.dele_nombre='C.S.E.T'
and par.part_gene='F'
and par.part_fecnac>='1998-01-01'
and par.part_fecnac<='1998-12-31';

-- 6 
select part_id, part_nom, part_ape, part_gene, part_fecnac, timestampdiff(year, part_fecnac, curdate()) as edad, part_tele, part_ema 
from Participante
where part_fecnac='1996-05-13';

-- 7 
select par.part_id, par.part_nom, par.part_ape,
rec.reco_vehplac, rec.reco_rutid, rec.reco_fecha,
veh.veh_placa
from Participante par, Ruta rut, Recorrido rec, Vehiculo veh, Servicio ser
where veh.veh_placa=rec.reco_vehplac
and rut.ruta_id=rec.reco_rutid
and par.part_id=ser.serv_partid
and rec.reco_id=ser.serv_recoid
and par.part_rol='Experto'
and par.part_deleid=1
and rut.ruta_id='2'
and veh.veh_placa='123-BND'
and reco_fecha>='2023-09-11'
and reco_fecha<='2023-09-24';

-- 8
select distinct hot.hotel_nom, del.dele_nombre
from Participante par, Hotel hot, Delegacion del, Registro  reg, Habitacion hab
where del.dele_id=par.part_deleid
and hab.hab_num=reg.reg_habinum 
and par.part_id=reg.reg_partid
and hot.hotel_nit=hab.hab_hotnit
and hot.hotel_nom='El gran Márquez';

-- 9
select hot.hotel_nom, hab.hab_num
from Participante par, Registro reg, Habitacion hab, Hotel hot
where hot.hotel_nit=hab.hab_hotnit
and hab.hab_num=reg.reg_habinum
and par.part_id=reg.reg_partid
and par.part_nom='Pedro';

-- 10
select veh.*,rut.*
from Vehiculo veh, Ruta rut, Participante par, Recorrido rec, Servicio ser 
where veh.veh_placa=rec.reco_vehplac
and rut.ruta_id=rec.reco_rutid
and par.part_id=ser.serv_partid
and rec.reco_id=ser.serv_recoid
and par.part_id=1098754322;
 