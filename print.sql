create database print;
 use print;
create table customer(cID int auto_increment,fullName varchar(30) not null,email varchar(30)not null,phone int not null,constraint primary key cpk(cID));
create table `order`(oID int,cID int not null,orderDate date not null,status varchar(30) not null,totalAmnt varchar(30)not null,constraint primary key opk(oID),constraint foreign key cfk(cID)references customer(cID)on delete cascade on update cascade);
create table product(pID int,name varchar(30) not null,price varchar(30) not null,constraint primary key ppk(pID));
create table orderitms(itemsID int,oID int not null,pID int not null,quantity int not null,constraint primary key ordpk(itemsID),constraint foreign key ofk(oID)references `order`(oID)on delete cascade on update cascade,constraint foreign key pfk(pID)references product(pID)on delete cascade on update cascade);
create table payment(payID int,oID int not null,method varchar(30)not null,constraint primary key pypk(payID),constraint foreign key orfk(oID)references `order`(oID)on delete cascade on update cascade);
create table admin(adminID int,fullName varchar(30)not null,password varchar(30) not null,role varchar(30) not null,constraint primary key adpk(adminID));