-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 01, 2026 kell 09:01 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `transaktsioon123`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `spTeeTellimus` ()   begin
    declare v_veateade text;
    declare exit handler for sqlexception
    begin
        get diagnostics condition 1 v_veateade = message_text;
        rollback;
        select v_veateade as veateade;
    end;

    start transaction;
        update tblLadu set KogusLaus = KogusLaus - 50
        where ToodeId = 1;

        update tblTellimus set KogusTellitud = KogusTellitud + 50
        where TellimusId = 1;
    commit;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `spUlekanne` (IN `p_Summa` DECIMAL(10,2))   begin
    declare exit handler for sqlexception
        rollback;

    start transaction;
        update tblHoiusarve set Saldo = Saldo + p_Summa
        where KliendiNr = 201;

        update tblArveldusarve set Saldo = Saldo - p_Summa
        where KliendiNr = 201;
    commit;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateAddress` ()   begin
    declare exit handler for sqlexception
        rollback;

    start transaction;
        update tblMailingAddress set City = 'LONDON12'
        where AddressId = 1 and EmployeeNumber = 101;

        update tblPhysicalAddress set City = 'LONDON LONDON'
        where AddressId = 1 and EmployeeNumber = 101;
    commit;
end$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblarveldusarve`
--

CREATE TABLE `tblarveldusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblarveldusarve`
--

INSERT INTO `tblarveldusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 250.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblhoiusarve`
--

CREATE TABLE `tblhoiusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblhoiusarve`
--

INSERT INTO `tblhoiusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 2250.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblladu`
--

CREATE TABLE `tblladu` (
  `ToodeId` int(11) NOT NULL,
  `Nimetus` varchar(50) DEFAULT NULL,
  `Hind` decimal(10,2) DEFAULT NULL,
  `KogusLaus` int(11) DEFAULT NULL CHECK (`KogusLaus` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblladu`
--

INSERT INTO `tblladu` (`ToodeId`, `Nimetus`, `Hind`, `KogusLaus`) VALUES
(1, 'Hiir', 25.00, 8),
(2, 'Klaviatuur', 60.00, 5),
(3, 'Monitor', 180.00, 4);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblmailingaddress`
--

CREATE TABLE `tblmailingaddress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblmailingaddress`
--

INSERT INTO `tblmailingaddress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON12', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblphysicaladdress`
--

CREATE TABLE `tblphysicaladdress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblphysicaladdress`
--

INSERT INTO `tblphysicaladdress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON LON', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tbltellimus`
--

CREATE TABLE `tbltellimus` (
  `TellimusId` int(11) NOT NULL,
  `ToodeId` int(11) DEFAULT NULL,
  `Klient` varchar(50) DEFAULT NULL,
  `KogusTellitud` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tbltellimus`
--

INSERT INTO `tbltellimus` (`TellimusId`, `ToodeId`, `Klient`, `KogusTellitud`) VALUES
(1, 1, 'Juku Tamm', 3),
(2, 2, 'Kati Kask', 1),
(3, 3, 'Mati Mets', 1);

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `tblarveldusarve`
--
ALTER TABLE `tblarveldusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `tblhoiusarve`
--
ALTER TABLE `tblhoiusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `tblladu`
--
ALTER TABLE `tblladu`
  ADD PRIMARY KEY (`ToodeId`);

--
-- Indeksid tabelile `tblmailingaddress`
--
ALTER TABLE `tblmailingaddress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tblphysicaladdress`
--
ALTER TABLE `tblphysicaladdress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tbltellimus`
--
ALTER TABLE `tbltellimus`
  ADD PRIMARY KEY (`TellimusId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
