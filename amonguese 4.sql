-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-11-2023 a las 17:59:49
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `amonguese`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cita`
--

CREATE TABLE `cita` (
  `id_cita` int(11) NOT NULL,
  `run_duenio` int(8) NOT NULL,
  `id_mascota` int(100) NOT NULL,
  `fecha` date NOT NULL COMMENT 'YYYY/MM/DD',
  `hora` varchar(6) NOT NULL COMMENT 'HH:MM',
  `tipo_atencion` varchar(50) NOT NULL COMMENT 'Peluqueria/Clinica'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cita`
--

INSERT INTO `cita` (`id_cita`, `run_duenio`, `id_mascota`, `fecha`, `hora`, `tipo_atencion`) VALUES
(1, 21242431, 7, '2023-11-20', '11:30', 'Clinica'),
(2, 21242431, 8, '2023-11-14', '11:30', 'Clinica'),
(3, 21392323, 9, '2023-11-14', '10:15', 'Vacunas'),
(4, 21242431, 1, '2023-11-18', '12:00', 'Peluqueria');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `control`
--

CREATE TABLE `control` (
  `idControl` int(6) NOT NULL,
  `idMascota` int(5) NOT NULL,
  `run` int(8) NOT NULL,
  `bitacora` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `duenio`
--

CREATE TABLE `duenio` (
  `run` int(8) NOT NULL COMMENT 'RUT DUEÑO',
  `dv` varchar(1) NOT NULL COMMENT 'DIGITO VERIFICADOR',
  `nombre` varchar(100) NOT NULL COMMENT 'NOMBRE DUEÑO',
  `num_celular` int(9) NOT NULL COMMENT 'NUMERO DE TELEFONO',
  `direccion` varchar(100) NOT NULL COMMENT 'DIRECCION',
  `correo` varchar(30) DEFAULT NULL COMMENT 'CORREO ELECTRONICO'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `duenio`
--

INSERT INTO `duenio` (`run`, `dv`, `nombre`, `num_celular`, `direccion`, `correo`) VALUES
(11345678, '9', 'Esteban Correa', 123456789, 'SanBeca', NULL),
(12345678, '9', 'Sofia Sepulveda', 23456789, 'nuncajamas331', 'sofisofi123@gmail.com'),
(12899357, '6', 'Miguel Molins', 912345678, 'Gabriel Cruz 1771', 'miguel.molinsj@gmail.com'),
(21242431, '5', 'Matias Molins', 931173346, 'Buin', 'm.molins03@gmail.com'),
(21392323, '4', 'Paloma Leiva', 992123966, 'LOS TILOS', 'pleiva831@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascota`
--

CREATE TABLE `mascota` (
  `id_mascota` int(100) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `edad` int(100) NOT NULL COMMENT 'edad en meses',
  `esterilizado` varchar(2) NOT NULL COMMENT 'S=Si / N=No',
  `codigo_chip` int(15) DEFAULT NULL,
  `tipo_mascota` varchar(6) NOT NULL,
  `raza` varchar(30) NOT NULL,
  `sexo` varchar(15) NOT NULL,
  `run_duenio` int(8) NOT NULL,
  `alergias` varchar(200) DEFAULT NULL,
  `enfer_cronicas` varchar(100) DEFAULT NULL,
  `vacunas` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mascota`
--

INSERT INTO `mascota` (`id_mascota`, `nombre`, `edad`, `esterilizado`, `codigo_chip`, `tipo_mascota`, `raza`, `sexo`, `run_duenio`, `alergias`, `enfer_cronicas`, `vacunas`) VALUES
(1, 'Copo', 24, 'N', NULL, 'Perro', 'Poodle', 'Macho', 21242431, '', '', 'Nobivac KC, Rabia, Sextuple, '),
(2, 'Linou', 14, 'S', NULL, 'Gato', 'Feline', 'Macho', 21242431, '', '', ', Rabia, , Triple Felina'),
(3, 'fofi', 45, 'S', NULL, 'Gato', 'siames', 'Macho', 12345678, 'no', 'no', ', Rabia, , Triple Felina'),
(4, 'Firulais', 25, 'N', NULL, 'Perro', 'Galgo', 'Macho', 11345678, '', '', 'Nobivac KC, Rabia, Sextuple, '),
(5, 'Sultan', 82, 'N', NULL, 'Perro', 'Rottwailas', 'Macho', 12899357, 'penisilina', 'vesicula', 'Nobivac KC, Rabia, Sextuple, '),
(6, 'Kiara', 20, 'S', NULL, 'Gato', 'Gata', 'Hembra', 21242431, '', '', ', , , '),
(7, 'Felix', 13, 'S', NULL, 'Gato', 'Gatuno', 'Macho', 21242431, '', '', ', Rabia, , Triple Felina'),
(8, 'Guante', 1, 'N', NULL, 'Gato', 'Gatuno', 'Macho', 21242431, NULL, NULL, NULL),
(9, 'Piraña', 24, 'S', NULL, 'Gato', 'Gatuso', 'Macho', 21392323, NULL, NULL, ', Rabia, , Triple Felina');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cita`
--
ALTER TABLE `cita`
  ADD PRIMARY KEY (`id_cita`),
  ADD KEY `run_duenio` (`run_duenio`),
  ADD KEY `id_mascota` (`id_mascota`);

--
-- Indices de la tabla `control`
--
ALTER TABLE `control`
  ADD PRIMARY KEY (`idControl`),
  ADD KEY `idmascota_control` (`idMascota`),
  ADD KEY `run_control` (`run`);

--
-- Indices de la tabla `duenio`
--
ALTER TABLE `duenio`
  ADD PRIMARY KEY (`run`),
  ADD UNIQUE KEY `run_duenio` (`run`) USING BTREE;

--
-- Indices de la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD PRIMARY KEY (`id_mascota`) USING BTREE,
  ADD UNIQUE KEY `codigo_chip` (`codigo_chip`),
  ADD KEY `run_duenio` (`run_duenio`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cita`
--
ALTER TABLE `cita`
  MODIFY `id_cita` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `control`
--
ALTER TABLE `control`
  MODIFY `idControl` int(6) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `mascota`
--
ALTER TABLE `mascota`
  MODIFY `id_mascota` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cita`
--
ALTER TABLE `cita`
  ADD CONSTRAINT `cita_ibfk_1` FOREIGN KEY (`id_mascota`) REFERENCES `mascota` (`id_mascota`) ON UPDATE CASCADE,
  ADD CONSTRAINT `cita_ibfk_2` FOREIGN KEY (`run_duenio`) REFERENCES `duenio` (`run`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `control`
--
ALTER TABLE `control`
  ADD CONSTRAINT `idmascota_control` FOREIGN KEY (`idMascota`) REFERENCES `mascota` (`id_mascota`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `run_control` FOREIGN KEY (`run`) REFERENCES `duenio` (`run`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD CONSTRAINT `mascota_ibfk_1` FOREIGN KEY (`run_duenio`) REFERENCES `duenio` (`run`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
