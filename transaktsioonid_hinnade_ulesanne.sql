create database transaktsioon123;
use transaktsioon123;

CREATE TABLE tblMailingAddress
(
    AddressId int NOT NULL PRIMARY KEY,
    EmployeeNumber int,
    HouseNumber nvarchar(50),
    StreetAddress nvarchar(50),
    City nvarchar(10),
    PostalCode nvarchar(50)
);

CREATE TABLE tblPhysicalAddress
(
    AddressId int NOT NULL PRIMARY KEY,
    EmployeeNumber int,
    HouseNumber nvarchar(50),
    StreetAddress nvarchar(50),
    City nvarchar(10),
    PostalCode nvarchar(50)
);

INSERT INTO tblMailingAddress (AddressId, EmployeeNumber, HouseNumber, StreetAddress, City, PostalCode)
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress (AddressId, EmployeeNumber, HouseNumber, StreetAddress, City, PostalCode)
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

---

Create Procedure spUpdateAddress
as
Begin
    Begin Try
        Begin Transaction
            Update tblMailingAddress set City = 'LONDON'
            where AddressId = 1 and EmployeeNumber = 101

            Update tblPhysicalAddress set City = 'LONDON'
            where AddressId = 1 and EmployeeNumber = 101
        Commit Transaction
    End Try
    Begin Catch
        Rollback Transaction
    End Catch
End

EXEC spUpdateAddress

Select * from tblMailingAddress
Select * from tblPhysicalAddress

DROP PROCEDURE spUpdateAddress
--

Alter Procedure spUpdateAddress
as
Begin
    Begin Try
        Begin Transaction
            Update tblMailingAddress set City = 'LONDON1'
            where AddressId = 1 and EmployeeNumber = 101

            Update tblPhysicalAddress set City = 'LONDON LONDON'
            where AddressId = 1 and EmployeeNumber = 101
        Commit Transaction
        Print 'Transaction Committed'
    End Try
    Begin Catch
        Rollback Transaction
        Print 'Transaction Rolled Back'
    End Catch
End

EXEC spUpdateAddress

Select * from tblMailingAddress
Select * from tblPhysicalAddress

--

update tblMailingAddress
set City = 'LONDON12'
where EmployeeNumber = 101

update tblPhysicalAddress
set City = 'LONDON LONDON'
where EmployeeNumber = 101

Select * from tblMailingAddress
Select * from tblPhysicalAddress

---
/**osa2**/

create table tblArveldusarve (
    KontoId int not null primary key,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10,2) check (Saldo >= 0)
)

create table tblHoiusarve (
    KontoId int not null primary key,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10,2) check (Saldo >= 0)
)

insert into tblArveldusarve values (1, 201, 'Mari Maasikas', 500.00)
insert into tblHoiusarve values (1, 201, 'Mari Maasikas', 1000.00)

Select * from tblArveldusarve
Select * from tblHoiusarve

--

create procedure spUlekanne
as
begin
    begin try
        begin transaction
            update tblHoiusarve set Saldo = Saldo + 200
            where KliendiNr = 201

            update tblArveldusarve set Saldo = Saldo - 200
            where KliendiNr = 201
        commit transaction
    end try
    begin catch
        rollback transaction
    end catch
end

exec spUlekanne

select * from tblArveldusarve
select * from tblHoiusarve

--

alter procedure spUlekanne
as
begin
    begin try
        begin transaction
            update tblHoiusarve set Saldo = Saldo + 1000
            where KliendiNr = 201

            update tblArveldusarve set Saldo = Saldo - 1000
            where KliendiNr = 201
        commit transaction
    end try
    begin catch
        rollback transaction
    end catch
end

exec spUlekanne

select * from tblArveldusarve
select * from tblHoiusarve

--

update tblHoiusarve
set Saldo = Saldo + 1000
where KliendiNr = 201

update tblArveldusarve
set Saldo = Saldo - 1000
where KliendiNr = 201

select * from tblArveldusarve
select * from tblHoiusarve

--

alter procedure spUlekanne
    @Summa decimal(10,2)
as
begin
    begin try
        begin transaction
            update tblHoiusarve set Saldo = Saldo + @Summa
            where KliendiNr = 201

            update tblArveldusarve set Saldo = Saldo - @Summa
            where KliendiNr = 201
        commit transaction
    end try
    begin catch
        rollback transaction
    end catch
end

exec spUlekanne @Summa = 50

select * from tblArveldusarve
select * from tblHoiusarve

--
/**osa3**/

create table tblLadu (
    ToodeId int not null primary key,
    Nimetus nvarchar(50),
    Hind decimal(10,2),
    KogusLaus int check (KogusLaus >= 0)
)

create table tblTellimus (
    TellimusId int not null primary key,
    ToodeId int,
    Klient nvarchar(50),
    KogusTellitud int
)

insert into tblLadu values (1, 'Hiir', 25, 10)
insert into tblLadu values (2, 'Klaviatuur', 60, 5)
insert into tblLadu values (3, 'Monitor', 180, 4)

insert into tblTellimus values (1, 1, 'Juku Tamm', 1)
insert into tblTellimus values (2, 2, 'Kati Kask', 1)
insert into tblTellimus values (3, 3, 'Mati Mets', 1)

select * from tblLadu
select * from tblTellimus

--

create procedure spTeeTellimus
as
begin
    begin try
        begin transaction
            update tblLadu set KogusLaus = KogusLaus - 2
            where ToodeId = 1

            update tblTellimus set KogusTellitud = KogusTellitud + 2
            where TellimusId = 1
        commit transaction
    end try
    begin catch
        rollback transaction
        print error_message()
    end catch
end

exec spTeeTellimus

select * from tblLadu
select * from tblTellimus

alter procedure spTeeTellimus
as
begin
    begin try
        begin transaction
            update tblLadu set KogusLaus = KogusLaus - 50
            where ToodeId = 1

            update tblTellimus set KogusTellitud = KogusTellitud + 50
            where TellimusId = 1
        commit transaction
    end try
    begin catch
        rollback transaction
        print error_message()
    end catch
end

exec spTeeTellimus

select * from tblLadu
select * from tblTellimus
