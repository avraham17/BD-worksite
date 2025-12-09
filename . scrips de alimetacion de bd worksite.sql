-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-12-2025 a las 17:52:43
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
-- Base de datos: `version1-worksite`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `Nit_empresa` int(11) NOT NULL COMMENT 'numero unico de identificación d ela empresa',
  `nombre` varchar(25) NOT NULL COMMENT 'nombre de la empresa',
  `sector` varchar(25) NOT NULL COMMENT 'describe el sector o area perteneciente de la empresa',
  `ubicación` varchar(45) NOT NULL COMMENT 'direccion geografica exacta de la empresa',
  `telefono` varchar(12) NOT NULL,
  `correo` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`Nit_empresa`, `nombre`, `sector`, `ubicación`, `telefono`, `correo`) VALUES
(804036574, 'clinic pc', 'tecnologico', 'carrea  24 #578 bogota', '+57 23546987', 'clinicpc@hotmail.com.co');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `oferta_laboral`
--

CREATE TABLE `oferta_laboral` (
  `id` int(11) NOT NULL,
  `titulo_oferta` varchar(45) NOT NULL COMMENT 'nombre del la vancante disponible',
  `ubicación` varchar(15) NOT NULL COMMENT 'ciudad especifica perteneciente de la oferta',
  `descripcion` varchar(600) NOT NULL COMMENT 'especificacion de la vacante disponible con sus respectivos requisitos',
  `salario` decimal(10,0) NOT NULL COMMENT 'valor a pagar por parte de la entidad',
  `requisitos` varchar(65) NOT NULL COMMENT 'especificación de lo que se necesita para el cargo ',
  `empresa_entidad` varchar(30) NOT NULL COMMENT 'entidad o empresa promotora de la vacante \n',
  `tipo_contrato` varchar(45) NOT NULL COMMENT 'tipo de contrato a adquirir\n',
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo' COMMENT 'estado de actividad de la oferta ',
  `fecha_publicación` date NOT NULL COMMENT 'dia exacto de la publicación de la oferta'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `oferta_laboral`
--

INSERT INTO `oferta_laboral` (`id`, `titulo_oferta`, `ubicación`, `descripcion`, `salario`, `requisitos`, `empresa_entidad`, `tipo_contrato`, `estado`, `fecha_publicación`) VALUES
(1, 'asesor financiero', 'carrera 8 # 54-', 'esta vancate es para un profesional que se destaque en el sector financiero ', 3, 'se necesita tecnologo o profesional con experiencia laboral de mi', 'Banco de bogota', 'fijo a un año', 'activo', '0000-00-00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reclutadores_(entidad)`
--

CREATE TABLE `reclutadores_(entidad)` (
  `id` int(11) NOT NULL,
  `nombres` varchar(25) NOT NULL,
  `apellidos` varchar(25) NOT NULL,
  `tipo_documento` enum('cc','ce') NOT NULL DEFAULT 'cc',
  `identificacion` varchar(45) NOT NULL,
  `numero` varchar(10) NOT NULL,
  `correo` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `reclutadores_(entidad)`
--

INSERT INTO `reclutadores_(entidad)` (`id`, `nombres`, `apellidos`, `tipo_documento`, `identificacion`, `numero`, `correo`) VALUES
(1, 'stiven fabian', 'rodriguez torres', 'cc', '1008365489', '3165789654', 'stivenf@hotmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol_(cargo_general_web)`
--

CREATE TABLE `rol_(cargo_general_web)` (
  `id` int(11) NOT NULL,
  `titulo` varchar(15) NOT NULL,
  `descripción` varchar(100) DEFAULT NULL,
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `rol_(cargo_general_web)`
--

INSERT INTO `rol_(cargo_general_web)` (`id`, `titulo`, `descripción`, `estado`) VALUES
(2, 'usuario', 'usurio secular', 'activo'),
(3, 'propietario', 'dueña de la web', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL COMMENT 'este campo pertenence al codigo unico del usuario',
  `nombres` varchar(45) NOT NULL COMMENT 'campo corresponde al nombre personal de usuario',
  `apellidos` varchar(45) NOT NULL COMMENT 'este campo pertenece al apellido personal del usuario',
  `contraseña` varchar(45) NOT NULL COMMENT 'este campo pertenece ala contraseña personal del usuario',
  `tipo_identificación` enum('CC','CE') NOT NULL DEFAULT 'CC' COMMENT 'este campo pertenece al tipo de identificación que se tiene',
  `cedula` varchar(16) NOT NULL COMMENT 'este campo pertenece al numero unico de identificación personal',
  `fecha_nacimiento` date NOT NULL COMMENT 'este campo pertenece ala fecha de nacimiento del ususario',
  `correo_electronico` varchar(50) NOT NULL COMMENT 'esgte campo corresponde al correo personal activo que se debe tener',
  `genero` char(1) NOT NULL DEFAULT 'N' COMMENT 'este campo pertenece genero personal del usuario M (masculino),F(femenino),O(otros),N(ninugno)',
  `numero_telefono` varchar(10) NOT NULL COMMENT 'este campo pertenece al numero personal del usuario',
  `rol` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombres`, `apellidos`, `contraseña`, `tipo_identificación`, `cedula`, `fecha_nacimiento`, `correo_electronico`, `genero`, `numero_telefono`, `rol`) VALUES
(1, 'juan alejandro', 'asprilla angulo', '5246658', 'CC', '1111987654', '0000-00-00', 'juanA@outlook.com', 'm', '3165794123', 'propietario');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD UNIQUE KEY `Nit_empresa_UNIQUE` (`Nit_empresa`),
  ADD UNIQUE KEY `correo_UNIQUE` (`correo`);

--
-- Indices de la tabla `oferta_laboral`
--
ALTER TABLE `oferta_laboral`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reclutadores_(entidad)`
--
ALTER TABLE `reclutadores_(entidad)`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo_UNIQUE` (`correo`),
  ADD UNIQUE KEY `identificacion_UNIQUE` (`identificacion`);

--
-- Indices de la tabla `rol_(cargo_general_web)`
--
ALTER TABLE `rol_(cargo_general_web)`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `titulo_UNIQUE` (`titulo`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cedula_UNIQUE` (`cedula`),
  ADD UNIQUE KEY `correo_electronico_UNIQUE` (`correo_electronico`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `Nit_empresa` int(11) NOT NULL AUTO_INCREMENT COMMENT 'numero unico de identificación d ela empresa', AUTO_INCREMENT=804036575;

--
-- AUTO_INCREMENT de la tabla `oferta_laboral`
--
ALTER TABLE `oferta_laboral`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `reclutadores_(entidad)`
--
ALTER TABLE `reclutadores_(entidad)`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `rol_(cargo_general_web)`
--
ALTER TABLE `rol_(cargo_general_web)`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'este campo pertenence al codigo unico del usuario', AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
