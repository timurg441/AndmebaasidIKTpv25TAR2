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

UPDATE tblMailingAddress
SET City = 'LONDON12'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE EmployeeNumber = 101;

Select * from tblMailingAddress
Select * from tblPhysicalAddress

---
/**osa2**/

CREATE TABLE tblArveldusarve
(
    KontoId int NOT NULL PRIMARY KEY,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10, 2) CHECK (Saldo >= 0)
);

CREATE TABLE tblHoiusarve
(
    KontoId int NOT NULL PRIMARY KEY,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10, 2) CHECK (Saldo >= 0)
);

INSERT INTO tblArveldusarve (KontoId, KliendiNr, Omanik, Saldo)
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve (KontoId, KliendiNr, Omanik, Saldo)
VALUES (1, 201, 'Mari Maasikas', 1000.00);

Select * from tblArveldusarve
Select * from tblHoiusarve

--

CREATE PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve SET Saldo = Saldo + 200.00
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve SET Saldo = Saldo - 200.00
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;
GO

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

--

ALTER PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve SET Saldo = Saldo + 1000.00
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve SET Saldo = Saldo - 1000.00
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;
GO

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

--

UPDATE tblHoiusarve
SET Saldo = Saldo + 1000.00
WHERE KliendiNr = 201;

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000.00
WHERE KliendiNr = 201;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

--

ALTER PROCEDURE spUlekanne
    @Summa decimal(10, 2)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve SET Saldo = Saldo + @Summa
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve SET Saldo = Saldo - @Summa
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;
GO

EXEC spUlekanne @Summa = 50;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

--
/**osa3**/

CREATE TABLE tblLadu
(
    ToodeId int NOT NULL PRIMARY KEY,
    Nimetus nvarchar(50),
    Hind decimal(10, 2),
    KogusLaus int CHECK (KogusLaus >= 0)
);

CREATE TABLE tblTellimus
(
    TellimusId int NOT NULL PRIMARY KEY,
    ToodeId int,
    Klient nvarchar(50),
    KogusTellitud int
);

INSERT INTO tblLadu (ToodeId, Nimetus, Hind, KogusLaus)
VALUES
    (1, 'Hiir', 25.00, 10),
    (2, 'Klaviatuur', 60.00, 5),
    (3, 'Monitor', 180.00, 4);

INSERT INTO tblTellimus (TellimusId, ToodeId, Klient, KogusTellitud)
VALUES
    (1, 1, 'Juku Tamm', 1),
    (2, 2, 'Kati Kask', 1),
    (3, 3, 'Mati Mets', 1);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

--

Create Procedure spTeeTellimus
as
Begin
    Begin Try
        Begin Transaction
            Update tblLadu set KogusLaus = KogusLaus - 2
            where ToodeId = 1

            Update tblTellimus set KogusTellitud = KogusTellitud + 2
            where TellimusId = 1
        Commit Transaction
        Print 'Transaction Committed'
    End Try
    Begin Catch
        Rollback Transaction
        Print 'Transaction Rolled Back'
        Print ERROR_MESSAGE()
    End Catch
End

EXEC spTeeTellimus

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

Alter Procedure spTeeTellimus
as
Begin
    Begin Try
        Begin Transaction
            Update tblLadu set KogusLaus = KogusLaus - 50
            where ToodeId = 1

            Update tblTellimus set KogusTellitud = KogusTellitud + 50
            where TellimusId = 1
        Commit Transaction
        Print 'Transaction Committed'
    End Try
    Begin Catch
        Rollback Transaction
        Print 'Transaction Rolled Back'
        Print ERROR_MESSAGE()
    End Catch
End

EXEC spTeeTellimus

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;