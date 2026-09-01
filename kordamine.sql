--connect to DB - (localdb)\MSSQLLocalDB

use kordamineIKT25;
Create TABLE opilane(
opilaneID int Primary Key identity(1,1),
nimi varchar(50),
isikukood char(11) not null,
ryhmId int);

Create TABLE ryhm(
ryhmId int Primary Key identity(1,1),
ryhmNimi char(10) Unique,
opilasteArv int);

--tabeli kustutamine
DROP TABLE opilane;

--välisvõti - FK
ALTER TABLE opilane ADD FOREIGN KEY (ryhmId) REFERENCES ryhm(ryhmId);

--õiguste määramine varem tehtud kasutajale
GRANT SELECT TO opilaneTimur; --saab vaadata kõik tabeleid
GRANT INSERT ON opilane TO opilaneTimur; --saab lisada ainult tabelisse opilane

DENY DELETE TO opilaneTimur;
