-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-01-2025 a las 00:04:14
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
-- Base de datos: `uta_drive`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `combustible`
--

CREATE TABLE `combustible` (
  `id_combustible` int(11) NOT NULL,
  `tipo_combustible` enum('Gasolina','Diesel') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `combustible`
--

INSERT INTO `combustible` (`id_combustible`, `tipo_combustible`) VALUES
(1, 'Gasolina'),
(2, 'Diesel');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_vehiculo`
--

CREATE TABLE `detalle_vehiculo` (
  `id_detalle` int(11) NOT NULL,
  `matricula_vehiculo` varchar(10) DEFAULT NULL,
  `id_marca_vehiculo` int(11) DEFAULT NULL,
  `id_modelo_vehiculo` int(11) DEFAULT NULL,
  `caracteristicas` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_vehiculo`
--

INSERT INTO `detalle_vehiculo` (`id_detalle`, `matricula_vehiculo`, `id_marca_vehiculo`, `id_modelo_vehiculo`, `caracteristicas`) VALUES
(11, 'GHD-5424', 1, 1, 'Camara de retro y A/C'),
(18, 'MDK-1388', 7, 28, '4x4, A/C');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `devolucion`
--

CREATE TABLE `devolucion` (
  `id_devolucion` int(11) NOT NULL,
  `id_reserva` int(11) NOT NULL,
  `fecha_devolucion` date NOT NULL,
  `estado_tanque` int(11) NOT NULL,
  `estado_limpieza` int(11) NOT NULL,
  `estado_danio` int(11) NOT NULL,
  `cargos_adicionales_retraso` decimal(10,2) NOT NULL,
  `cargos_adicionales` decimal(10,2) NOT NULL,
  `total_pagar` decimal(10,2) NOT NULL,
  `observaciones` text DEFAULT NULL,
  `estado_devolucion` enum('Procesado','Por Cancelar') DEFAULT 'Por Cancelar'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `disponibilidad_vehiculo`
--

CREATE TABLE `disponibilidad_vehiculo` (
  `id_disponibilidad_vehiculo` int(11) NOT NULL,
  `estado_disponibilidad` enum('Disponible','No Disponible','Mantenimiento','Alquilado') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `disponibilidad_vehiculo`
--

INSERT INTO `disponibilidad_vehiculo` (`id_disponibilidad_vehiculo`, `estado_disponibilidad`) VALUES
(1, 'Disponible'),
(2, 'No Disponible'),
(3, 'Mantenimiento'),
(4, 'No Disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `cedula_Empleado` varchar(10) DEFAULT NULL,
  `nombre_Empleado` varchar(50) NOT NULL,
  `apellido_Empleado` varchar(50) NOT NULL,
  `correo_Empleado` varchar(50) NOT NULL,
  `clave_Empleado` varchar(50) NOT NULL,
  `rol` enum('Administrador','Empleado') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`cedula_Empleado`, `nombre_Empleado`, `apellido_Empleado`, `correo_Empleado`, `clave_Empleado`, `rol`) VALUES
('1204119828', 'Sandra Jasmin', 'Chuez', 'sch2@gmail.com', '$2y$10$au0ibOyD0/GB//Yh5wFHxOhEehdEy/ZVzrU7Gpr4jYi', 'Empleado'),
('1802924496', 'Mario', 'Villarroel Urru', 'mv2@gmail.com', '123', 'Empleado'),
('1', 'admin', 'admin', 'admin2@gmail.com', '123', 'Administrador'),
('120', 'Ricardo', 'España', 're@gmail.com', '$2y$10$6kMpMSK/WOlGOy53jCFyMOYMDJRGcTOoxUBJ0EJPhEK', 'Empleado'),
('187873', 'Mario', 'Villa', 'mv22@gmail.com', '123', 'Empleado'),
('1850149905', 'Dalembert', 'Bravo', 'db2@gmail.com', '123', 'Empleado'),
('1313', 'San', 'Joa', 'skaks2@gmail.com', '12344', 'Empleado'),
('3873782', 'herny', 'sjj', 'sj@gmail.com', '$2y$10$VqHSjtC8eCulyiyft8IJveR2qMDMybUkQeFAVLWoez8', 'Empleado'),
('9999', 'SHAHA', 'SSHS', 'shsh@gmail.com', '$2y$10$JUZrVvrHPeSR.VoJckDfIehuq/Hb.Aq9tgNHU9tjwtO', 'Empleado'),
('2818', 'Camila', 'Zambrano', 'cz2@gmail.com', '$2y$10$vISi7yOrnHnAbrsydhgvKu8x3iT49WRNZOoSGInJSQh', 'Empleado'),
('38727', 'sapos', 'sapos', 'sapo2@gmail.com', '$2y$10$Dbd/XHXsA54G9VvYbZpOB.D0odMubM4pOaBA0Os0iJu', 'Administrador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estado_pago`
--

CREATE TABLE `estado_pago` (
  `id_estado_pago` int(11) NOT NULL,
  `estado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estado_pago`
--

INSERT INTO `estado_pago` (`id_estado_pago`, `estado`) VALUES
(1, 'Pendiente'),
(2, 'Completado'),
(3, 'Fallido');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `impuestos`
--

CREATE TABLE `impuestos` (
  `id_impuesto` int(11) NOT NULL,
  `porcentaje_iva` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `impuestos`
--

INSERT INTO `impuestos` (`id_impuesto`, `porcentaje_iva`) VALUES
(1, 15.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `id_marca` int(11) NOT NULL,
  `marca_vehiculo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marcas`
--

INSERT INTO `marcas` (`id_marca`, `marca_vehiculo`) VALUES
(1, 'Toyota'),
(2, 'Honda'),
(3, 'Ford'),
(4, 'Chevrolet'),
(5, 'BMW'),
(6, 'Volkswagen'),
(7, 'Nissan'),
(8, 'Mercedes-Benz'),
(9, 'Audi'),
(10, 'Mazda');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodos_pago`
--

CREATE TABLE `metodos_pago` (
  `id_metodo_pago` int(11) NOT NULL,
  `nombre_metodo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `metodos_pago`
--

INSERT INTO `metodos_pago` (`id_metodo_pago`, `nombre_metodo`) VALUES
(1, 'Tarjeta'),
(2, 'Efectivo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modelos`
--

CREATE TABLE `modelos` (
  `id_modelo` int(11) NOT NULL,
  `modelo_vehiculo` varchar(50) NOT NULL,
  `id_marca` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `modelos`
--

INSERT INTO `modelos` (`id_modelo`, `modelo_vehiculo`, `id_marca`) VALUES
(1, 'Corolla', 1),
(2, 'Hilux', 1),
(3, 'Camry', 1),
(4, 'Land Cruiser', 1),
(5, 'Civic', 2),
(6, 'Accord', 2),
(7, 'CR-V', 2),
(8, 'HR-V', 2),
(9, 'Mustang', 3),
(10, 'Focus', 3),
(11, 'F-150', 3),
(12, 'Explorer', 3),
(13, 'Malibu', 4),
(14, 'Silverado', 4),
(15, 'Equinox', 4),
(16, 'Camaro', 4),
(17, 'Series 3', 5),
(18, 'X5', 5),
(19, 'Series 7', 5),
(20, 'M4', 5),
(21, 'Golf', 6),
(22, 'Passat', 6),
(23, 'Tiguan', 6),
(24, 'Jetta', 6),
(25, 'Altima', 7),
(26, 'Sentra', 7),
(27, 'Rogue', 7),
(28, 'Frontier', 7),
(29, 'Clase E', 8),
(30, 'Clase S ', 8),
(31, 'GLC', 8),
(32, 'A-Class', 8),
(33, 'A3', 9),
(34, 'Q5', 9),
(35, 'A6', 9),
(36, 'Q7', 9),
(37, 'Mazda3', 10),
(38, 'CX-5', 10),
(39, 'Mazda6', 10),
(40, 'MX-5 Miata', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL,
  `id_reserva` int(11) NOT NULL,
  `monto_pago` decimal(10,2) NOT NULL,
  `fecha_pago` datetime NOT NULL DEFAULT current_timestamp(),
  `id_metodo_pago` int(11) NOT NULL,
  `id_estado_pago` int(11) NOT NULL,
  `fecha_vencimiento` varchar(5) NOT NULL,
  `numero_tarjeta` varchar(16) NOT NULL,
  `cvv` varchar(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id_pago`, `id_reserva`, `monto_pago`, `fecha_pago`, `id_metodo_pago`, `id_estado_pago`, `fecha_vencimiento`, `numero_tarjeta`, `cvv`) VALUES
(20, 85, 40.25, '2024-12-30 02:27:03', 1, 2, '12/25', '4828182717283748', '922');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `id_reserva` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `nombre_reservante` varchar(255) NOT NULL,
  `cedula_reservante` varchar(20) NOT NULL,
  `correo_reservante` varchar(255) NOT NULL,
  `telefono_reservante` varchar(20) NOT NULL,
  `matricula_vehiculo` varchar(10) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `dias_reserva` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `precio_total` decimal(10,2) NOT NULL,
  `id_impuesto` int(11) NOT NULL,
  `estado_reserva` enum('Pendiente','Confirmada','Cancelada') NOT NULL,
  `id_ubicacion_recogida` int(11) NOT NULL,
  `id_ubicacion_entrega` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`id_reserva`, `id_usuario`, `nombre_reservante`, `cedula_reservante`, `correo_reservante`, `telefono_reservante`, `matricula_vehiculo`, `fecha_inicio`, `fecha_fin`, `dias_reserva`, `precio`, `precio_total`, `id_impuesto`, `estado_reserva`, `id_ubicacion_recogida`, `id_ubicacion_entrega`) VALUES
(85, 63, 'Alexa Salazar', '938281', 'slsl@gmail.com', '3828', 'GHD-5424', '2024-12-25', '2024-12-28', 1, 35.00, 40.25, 1, 'Confirmada', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_vehiculos`
--

CREATE TABLE `tipo_vehiculos` (
  `id_tipo_vehiculo` int(11) NOT NULL,
  `tipo_vehiculo` enum('Autos','SUV','Camionetas','Vans') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_vehiculos`
--

INSERT INTO `tipo_vehiculos` (`id_tipo_vehiculo`, `tipo_vehiculo`) VALUES
(1, 'Autos'),
(2, 'SUV'),
(3, 'Camionetas'),
(4, 'Vans');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transmision`
--

CREATE TABLE `transmision` (
  `id_transmision` int(11) NOT NULL,
  `tipo_transmision` enum('Automatico','Manual') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `transmision`
--

INSERT INTO `transmision` (`id_transmision`, `tipo_transmision`) VALUES
(1, 'Automatico'),
(2, 'Manual');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ubicacion`
--

CREATE TABLE `ubicacion` (
  `id_ubicacion` int(11) NOT NULL,
  `nombre_ubicacion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ubicacion`
--

INSERT INTO `ubicacion` (`id_ubicacion`, `nombre_ubicacion`) VALUES
(1, 'Agencia Ambato Centro'),
(2, 'Aeropuerto Internacional Mariscal Sucre - Quito'),
(3, 'Quito-Centro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ubicaciones_recogida_devolucion`
--

CREATE TABLE `ubicaciones_recogida_devolucion` (
  `id` int(11) NOT NULL,
  `id_recogida_devolucion` int(11) DEFAULT NULL,
  `tipo` enum('recogida','devolucion') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ubicaciones_recogida_devolucion`
--

INSERT INTO `ubicaciones_recogida_devolucion` (`id`, `id_recogida_devolucion`, `tipo`) VALUES
(1, 1, 'recogida'),
(2, 3, 'recogida'),
(3, 2, 'recogida');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_Registro` int(11) NOT NULL,
  `nombre_Registro` varchar(100) NOT NULL,
  `apellido_Registro` varchar(100) NOT NULL,
  `correo_Registro` varchar(100) NOT NULL,
  `clave_Registro` varchar(100) NOT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expiration` datetime DEFAULT NULL,
  `verification_token` varchar(255) DEFAULT NULL,
  `verification_token_expiration` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_Registro`, `nombre_Registro`, `apellido_Registro`, `correo_Registro`, `clave_Registro`, `reset_token`, `reset_token_expiration`, `verification_token`, `verification_token_expiration`) VALUES
(1, 'da', 'bra', 'da@gmail.com', '123', NULL, NULL, NULL, NULL),
(2, 'db', 'db', 'db@gmail.com', '123', NULL, NULL, NULL, NULL),
(3, 'mia', 'mia', 'mia2@gmail.com', '123', NULL, NULL, NULL, NULL),
(4, 'audi', 'audi', 'audi2@gmail.com', '123', NULL, NULL, NULL, NULL),
(5, 'plan', 'plan', 'p2@gmail.com', '123', NULL, NULL, NULL, NULL),
(6, 'Maicol', 'Rojas', 'mr2@gmail.com', '123', NULL, NULL, NULL, NULL),
(7, 'Wilfrido', 'Chuez', 'wch2@gmail.com', '123', NULL, NULL, NULL, NULL),
(8, 'Dalembert Wilfrido', 'Bravo Chuez', 'ii2@gmail.com', '123', NULL, NULL, NULL, NULL),
(10, 'Rafa', 'Jara', 'rj@gmail.com', '123', NULL, NULL, NULL, NULL),
(11, 'po', 'po', 'po@gmail.com', '$2y$10$98UwUciSr38CeGxvEt5F/uhM6pZ1fEZEPfiRGkFlL/1KCEMyjHvVG', NULL, NULL, NULL, NULL),
(12, 'jj', 'jj', 'jj@gmail.com', '123', NULL, NULL, NULL, NULL),
(13, 'doctora', 'doctora', 'doctora2@gmail.com', '123', NULL, NULL, NULL, NULL),
(14, 'estefano', 'pacheco', 'ep@gmail.com', '123', NULL, NULL, NULL, NULL),
(15, 'eu', 'eu', 'eu@gmail.com', '123', NULL, NULL, NULL, NULL),
(18, 'teo', 'teo', 'tehoma3675@aleitar.com', '1010', '0e06356de5796432783288a3cd13d5add6282cc211ad9d42fc3a0cd0cb3f22d9452259edb94e830591c6ada9c8213a768feb', '2024-10-24 12:35:44', NULL, NULL),
(19, 'server', 'server', 'dalembertbravo2@gmail.com', 'prueba', NULL, NULL, NULL, NULL),
(21, 'kevin', 'kevin', 'tehoma3675@aleitar.com', '1010', '0e06356de5796432783288a3cd13d5add6282cc211ad9d42fc3a0cd0cb3f22d9452259edb94e830591c6ada9c8213a768feb', '2024-10-24 12:35:44', NULL, NULL),
(22, 'qq', 'qq', 'kohaji9706@bulatox.com', 'mio', NULL, NULL, NULL, NULL),
(23, 'ww', 'ww', 'tiwiyi6378@acroins.com', '1234', NULL, NULL, NULL, NULL),
(24, 'Kevin ', 'Ganan', 'kevinganan2901@gmail.com', '123', 'b95d8aae93e1fe9824b172d67dd2dd33c975ac798ade0083ee517d6d7ba60e07e6f581a24dc10b04aef041c18a60b2e7f390', '2024-10-25 11:15:57', NULL, NULL),
(25, 'Belen', 'Zambrano', 'bz2@gmail.com', '123', NULL, NULL, NULL, NULL),
(26, 'Pel', 'pel', 'tiwiyi6378@acroins.com', '1234', NULL, NULL, NULL, NULL),
(28, 'Cris', 'Santa', 'cs2@gmail.com', '123', NULL, NULL, NULL, NULL),
(29, 'Cris', 'Santa', 'jj2@gmail.com', '123', NULL, NULL, NULL, NULL),
(30, 'ooso', 'soso', 'sjsj@gmail.com', '1234', NULL, NULL, NULL, NULL),
(31, 'Cris', 'Santa', 'djdjdj@gmail.com', '123', NULL, NULL, NULL, NULL),
(32, 'Cris', 'Santa', 'alalal@gmail.com', '123', NULL, NULL, NULL, NULL),
(33, 'Jack', 'Sparrow', 'jk@gmail.com', '12345678', NULL, NULL, NULL, NULL),
(34, 'Abismo', 'Abismo', 'ab@gmail.com', '123', NULL, NULL, NULL, NULL),
(35, 'Camila', 'Zambrano2', 'cami2@gmail.com', '123', NULL, NULL, NULL, NULL),
(36, 'Ricardo', 'Chuez', 'rc@gmail.com', '123', NULL, NULL, NULL, NULL),
(37, 'Sandra', 'Cerezo', 'sc@gmail.com', '123', NULL, NULL, NULL, NULL),
(38, 'Estefano', 'Pac', 'ec@gmail.com', '123', NULL, NULL, NULL, NULL),
(39, 'Wilo', 'Bravo ', 'wb@gmail.com', '123', NULL, NULL, NULL, NULL),
(40, 'kk', 'kk', 'kk@gmail.com', '123', NULL, NULL, NULL, NULL),
(41, 'Estuardo', 'Villarroel', 'ev@gmail.com', '123', NULL, NULL, NULL, NULL),
(42, 'Belen', 'Zambrano', 'cb@gmail.com', '123', NULL, NULL, NULL, NULL),
(43, 'Fernando', 'Sanchez', 'fs@gmail.com', '123', NULL, NULL, NULL, NULL),
(44, 'sksk', 'kdkd', 'dkdk@gmail.com', '123', NULL, NULL, NULL, NULL),
(63, 'Dalembert W', 'Bra', 'dalembertbravo2@outlook.com', 'prueba', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `matricula_vehiculo` varchar(10) NOT NULL,
  `imagen_vehiculo` varchar(255) DEFAULT NULL,
  `año_vehiculo` int(11) NOT NULL,
  `color_vehiculo` varchar(20) NOT NULL,
  `id_combustible_pertenece` int(11) NOT NULL,
  `pasajeros_vehiculo` int(11) NOT NULL,
  `id_transmision_pertenece` int(11) NOT NULL,
  `id_tipo_vehiculo` int(11) NOT NULL,
  `precio_vehiculo` decimal(10,2) NOT NULL,
  `id_disponibilidad_pertenece` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`matricula_vehiculo`, `imagen_vehiculo`, `año_vehiculo`, `color_vehiculo`, `id_combustible_pertenece`, `pasajeros_vehiculo`, `id_transmision_pertenece`, `id_tipo_vehiculo`, `precio_vehiculo`, `id_disponibilidad_pertenece`) VALUES
('GHD-5424', 'vehiculo_6764a6b22fd20.jpg', 2024, 'Plateado', 1, 5, 2, 1, 35.00, 4),
('MDK-1388', 'vehiculo_6764aa6a6e6c6.jpg', 2024, 'Gris', 2, 5, 2, 3, 55.00, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `combustible`
--
ALTER TABLE `combustible`
  ADD PRIMARY KEY (`id_combustible`);

--
-- Indices de la tabla `detalle_vehiculo`
--
ALTER TABLE `detalle_vehiculo`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `matricula_vehiculo` (`matricula_vehiculo`),
  ADD KEY `id_marca_vehiculo` (`id_marca_vehiculo`),
  ADD KEY `id_modelo_vehiculo` (`id_modelo_vehiculo`);

--
-- Indices de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD PRIMARY KEY (`id_devolucion`),
  ADD KEY `id_reserva` (`id_reserva`);

--
-- Indices de la tabla `disponibilidad_vehiculo`
--
ALTER TABLE `disponibilidad_vehiculo`
  ADD PRIMARY KEY (`id_disponibilidad_vehiculo`);

--
-- Indices de la tabla `estado_pago`
--
ALTER TABLE `estado_pago`
  ADD PRIMARY KEY (`id_estado_pago`);

--
-- Indices de la tabla `impuestos`
--
ALTER TABLE `impuestos`
  ADD PRIMARY KEY (`id_impuesto`);

--
-- Indices de la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`id_marca`);

--
-- Indices de la tabla `metodos_pago`
--
ALTER TABLE `metodos_pago`
  ADD PRIMARY KEY (`id_metodo_pago`);

--
-- Indices de la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD PRIMARY KEY (`id_modelo`),
  ADD KEY `id_marca` (`id_marca`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `id_reserva` (`id_reserva`),
  ADD KEY `id_metodo_pago` (`id_metodo_pago`),
  ADD KEY `id_estado_pago` (`id_estado_pago`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `matricula_vehiculo` (`matricula_vehiculo`),
  ADD KEY `id_impuesto` (`id_impuesto`),
  ADD KEY `id_ubicacion_recogida` (`id_ubicacion_recogida`),
  ADD KEY `id_ubicacion_entrega` (`id_ubicacion_entrega`);

--
-- Indices de la tabla `tipo_vehiculos`
--
ALTER TABLE `tipo_vehiculos`
  ADD PRIMARY KEY (`id_tipo_vehiculo`);

--
-- Indices de la tabla `transmision`
--
ALTER TABLE `transmision`
  ADD PRIMARY KEY (`id_transmision`);

--
-- Indices de la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  ADD PRIMARY KEY (`id_ubicacion`);

--
-- Indices de la tabla `ubicaciones_recogida_devolucion`
--
ALTER TABLE `ubicaciones_recogida_devolucion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_recogida_devolucion` (`id_recogida_devolucion`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_Registro`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`matricula_vehiculo`),
  ADD KEY `id_combustible_pertenece` (`id_combustible_pertenece`),
  ADD KEY `id_transmision_pertenece` (`id_transmision_pertenece`),
  ADD KEY `id_tipo_vehiculo` (`id_tipo_vehiculo`),
  ADD KEY `id_disponibilidad_pertenece` (`id_disponibilidad_pertenece`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `combustible`
--
ALTER TABLE `combustible`
  MODIFY `id_combustible` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `detalle_vehiculo`
--
ALTER TABLE `detalle_vehiculo`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  MODIFY `id_devolucion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `disponibilidad_vehiculo`
--
ALTER TABLE `disponibilidad_vehiculo`
  MODIFY `id_disponibilidad_vehiculo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `estado_pago`
--
ALTER TABLE `estado_pago`
  MODIFY `id_estado_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `impuestos`
--
ALTER TABLE `impuestos`
  MODIFY `id_impuesto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `metodos_pago`
--
ALTER TABLE `metodos_pago`
  MODIFY `id_metodo_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `modelos`
--
ALTER TABLE `modelos`
  MODIFY `id_modelo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id_reserva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT de la tabla `tipo_vehiculos`
--
ALTER TABLE `tipo_vehiculos`
  MODIFY `id_tipo_vehiculo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `transmision`
--
ALTER TABLE `transmision`
  MODIFY `id_transmision` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  MODIFY `id_ubicacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `ubicaciones_recogida_devolucion`
--
ALTER TABLE `ubicaciones_recogida_devolucion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_Registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_vehiculo`
--
ALTER TABLE `detalle_vehiculo`
  ADD CONSTRAINT `detalle_vehiculo_ibfk_1` FOREIGN KEY (`matricula_vehiculo`) REFERENCES `vehiculos` (`matricula_vehiculo`),
  ADD CONSTRAINT `detalle_vehiculo_ibfk_2` FOREIGN KEY (`id_marca_vehiculo`) REFERENCES `marcas` (`id_marca`),
  ADD CONSTRAINT `detalle_vehiculo_ibfk_3` FOREIGN KEY (`id_modelo_vehiculo`) REFERENCES `modelos` (`id_modelo`);

--
-- Filtros para la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD CONSTRAINT `devolucion_ibfk_1` FOREIGN KEY (`id_reserva`) REFERENCES `reservas` (`id_reserva`);

--
-- Filtros para la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD CONSTRAINT `modelos_ibfk_1` FOREIGN KEY (`id_marca`) REFERENCES `marcas` (`id_marca`);

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`id_reserva`) REFERENCES `reservas` (`id_reserva`),
  ADD CONSTRAINT `pagos_ibfk_2` FOREIGN KEY (`id_metodo_pago`) REFERENCES `metodos_pago` (`id_metodo_pago`),
  ADD CONSTRAINT `pagos_ibfk_3` FOREIGN KEY (`id_estado_pago`) REFERENCES `estado_pago` (`id_estado_pago`);

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_Registro`),
  ADD CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`matricula_vehiculo`) REFERENCES `vehiculos` (`matricula_vehiculo`),
  ADD CONSTRAINT `reservas_ibfk_3` FOREIGN KEY (`id_impuesto`) REFERENCES `impuestos` (`id_impuesto`),
  ADD CONSTRAINT `reservas_ibfk_4` FOREIGN KEY (`id_ubicacion_recogida`) REFERENCES `ubicacion` (`id_ubicacion`),
  ADD CONSTRAINT `reservas_ibfk_5` FOREIGN KEY (`id_ubicacion_entrega`) REFERENCES `ubicacion` (`id_ubicacion`);

--
-- Filtros para la tabla `ubicaciones_recogida_devolucion`
--
ALTER TABLE `ubicaciones_recogida_devolucion`
  ADD CONSTRAINT `ubicaciones_recogida_devolucion_ibfk_1` FOREIGN KEY (`id_recogida_devolucion`) REFERENCES `ubicacion` (`id_ubicacion`);

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `vehiculos_ibfk_1` FOREIGN KEY (`id_combustible_pertenece`) REFERENCES `combustible` (`id_combustible`),
  ADD CONSTRAINT `vehiculos_ibfk_2` FOREIGN KEY (`id_transmision_pertenece`) REFERENCES `transmision` (`id_transmision`),
  ADD CONSTRAINT `vehiculos_ibfk_3` FOREIGN KEY (`id_tipo_vehiculo`) REFERENCES `tipo_vehiculos` (`id_tipo_vehiculo`),
  ADD CONSTRAINT `vehiculos_ibfk_4` FOREIGN KEY (`id_disponibilidad_pertenece`) REFERENCES `disponibilidad_vehiculo` (`id_disponibilidad_vehiculo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
