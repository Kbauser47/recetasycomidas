-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-10-2025 a las 23:03:58
-- Versión del servidor: 10.4.25-MariaDB
-- Versión de PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `afoc`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`) VALUES
(1, 'Sopas'),
(2, 'Segundos'),
(3, 'Jugos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `tiempo_preparacion` varchar(50) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `ingredientes` text NOT NULL,
  `pasos` text NOT NULL,
  `categoria_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `tiempo_preparacion`, `imagen`, `ingredientes`, `pasos`, `categoria_id`) VALUES
(1, 'Sopa de maní', 'Deliciosa sopa de maní tradicional boliviana.', '12.00', '30 min', 'mani.jpeg', '1 taza de maní\r\n2 papas\r\n1 zanahoria\r\n1 cucharadita de sal\r\n1 litro de agua\r\nPollo al gusto\r\nCebolla roja o morada\r\nAjo\r\nPimentón verde', 'PREPARACIÓN DE SOPA DE MANÍ\r\nEl maní se debe licuar bien. Debe quedar cremoso y sin grumos.\r\nPara asegurarte de que la mezcla esté cremosa, debes sacar un poquito en una cuchara, y tocar con el pulgar y el dedo índice. Si se sienten los granitos de maní, hay que continuar licuando.\r\nSi queda un poco grumosa, al comer la sopa parece que esos pedacitos se quedan en la garganta y te hacen toser y casi atragantarte. No queremos una mala experiencia asociada con esta sopa\r\nUna vez el maní está licuado, se continúa sellando el pollo y luego salteando las verduras.\r\nCasi cada comida boliviana empieza con ahogado, que es simplemente un poco de cebolla roja o morada, ajo y pimentón verde cocinado con un chorrito de aceite.\r\nA esto se le añade la mezcla del maní, un poco de agua o caldo de pollo, y las verduras que necesitan cocinarse por más tiempo como las zanahorias.\r\nEl maní debe cocinarse por bastante tiempo lo que ayuda a espesar la sopa.\r\nDespués de unos 20 minutos se le agrega el pollo y las otras verduras que son más fáciles de cocinar como las arvejas o chícharos, y las papas.', 1),
(2, 'Pique macho', 'Plato fuerte con carne, papas y salchichas.', '25.00', '45 min', 'pique.jpeg', '300g de carne de res\r\n2 papas grandes\r\n2 salchichas\r\n1 cebolla\r\nSalsa picante al gusto\r\nAceite', 'En primer lugar, pelamos las patatas y las cortamos en gajos. Las ponemos a freír en una sartén con abundante aceite de oliva. Si no tenemos el huevo duro, es el momento de ponerlo a cocer también.\r\nCortamos la cebolla en tiras, picamos la ternera en trozos y las salchichas en ruedas.\r\nMientras se fríen las patatas, en una cazuela ponemos 3 cucharadas de aceite de oliva y salteamos la carne de ternera junto a la cebolla cortada en tiras.\r\nTapamos la sartén para que la carne suelte jugos y dejamos que se haga durante unos 2 minutos, removiendo un par de veces durante este tiempo.\r\nSazonamos ahora la carne con pimienta negra al gusto y regamos con la salsa de soja y la cerveza. Dejamos cocinar 5 minutos ahora sin tapar e incorporamos las salchichas. Cocinamos otros 5 minutos removiendo de vez en cuando.\r\nDurante este tiempo hay que vigilar las patatas. Cuando estén doradas, las sacamos a una fuente con papel de cocina para que escurra el aceite sobrante.\r\nEn un plato grande o fuente montamos el pique a lo macho. En primer lugar, ponemos las patatas fritas, a continuación el picado de carne con sus jugos. Después el tomate y el pimiento cortados en rodajas y por último, el huevo duro cortado en dos o cuatro trozos.\r\n¡Y ya tenemos listo nuestro pique a lo macho!', 2),
(3, 'Jugo de durazno', 'Refrescante jugo natural de durazno.', '8.00', '5 min', 'Mocochinchi.jpg', '3 duraznos maduros\r\n200 ml de agua\r\nAzúcar al gusto\r\nHielo', 'Noche anterior, remojar los duraznos deshidratados en 1 litro de agua. Al día siguiente, en una olla grande, ponerlo a hervir con todas las especias, hinojo, y el resto del agua durante 30 a 45 minutos, o hasta que el fruto alcance la cocción deseada. Reservar.\r\nMientras, en una olla pequeña, preparar el caramelo vaciando 1 taza de azúcar. Derretir a fuego lento, revolviendo con una cuchara. Una vez derretido, apagar el fuego e incorporar de a poco 3 tazas del agua hirviendo sin dejar de revolver hasta que se integre por completo. Reservar. (No esperar a que el azúcar hierva porque se pondría amarga)\r\nUna vez terminadas ambas cocciones, dejar enfriar a temperatura ambiente. Retirar los duraznos cocidos a una jarra o frasco de vidrio y vaciar la mitad del caramelo. Diluir la otra mitad del caramelo y el resto del azúcar en el agua hervida. De ser necesario, aumentar azúcar a gusto.\r\nPara servir, colocar en un vaso uno o dos duraznos, una cucharada del caramelo y llenarlo con el agua hervida.', 3),
(4, 'Sopa de quinua', 'Sopa nutritiva boliviana elaborada con quinua y carne.', '10.00', '40 min', 'quinua.jpeg', '1 taza de quinua\r\n200 g de carne de res\r\n2 zanahorias\r\n1 cebolla\r\n1 tallo de apio\r\n1 nabo\r\n2 papas\r\n1/2 taza de arvejas\r\nSal, pimienta, orégano y comino al gusto', 'Poner el agua a hervir con un poco de sal y añadir la quinua.\r\nCortar la carne en trozos medianos y añadirlos a la quinua cuando esté lista.\r\nCocer hasta que la carne esté suave.\r\nLimpiar y cortar las zanahorias, cebolla, apio y nabo en pedazos pequeños.\r\nSofreír en aceite y condimentar con la sal, pimienta, orégano y comino al gusto.\r\nCortar las papas en cuadritos pequeños y echarlos en el caldo, junto con los vegetales ya sofritos y los guisantes.\r\nDejar hervir hasta que todo esté tierno.\r\nServir caliente con un poco de perejil picado por encima.', 1),
(5, 'Sopa de chairo', 'Tradicional sopa paceña a base de carne, chuño y maíz.', '12.00', '1 h', 'chairo.jpeg', '200 g de carne de res\r\n1 taza de maíz pelado\r\n1 taza de chuño remojado\r\n2 papas\r\n1 zanahoria\r\n1 cebolla\r\n1 tomate\r\nSal, pimienta, perejil al gusto', 'Para preparar esta sopa, primero es necesario hervir el maíz hasta que esté listo.\r\nEl chuño también debe estar remojado y pelado. Se recomienda remojar el chuño y el maíz desde la noche anterior.\r\nDespués, se debe pelar la papa y cortarla en trozos medianos, al igual que las verduras, que deben estar picadas en trozos alargados.\r\nLa sopa se prepara con la carne, la cual es preferible que esté reblandecida previamente.\r\nPara lograr este efecto, se suele utilizar la papaya.\r\nUna vez que todos los ingredientes han terminado de cocinarse, la sopa se sirve en platos hondos.\r\nPara darle un toque más tradicional, se pueden emplear platos de barro.\r\nSi se desea, se puede agregar una pizca de perejil en cada plato como decoración opcional.', 1),
(6, 'Caldo de pollo', 'Caldo tradicional con pollo, verduras y fideos.', '9.00', '2 h', 'caldoPollo.jpeg', '1 pollo troceado\r\n1 zanahoria\r\n1 cebolla\r\n2 papas\r\nFideos o macarrones\r\nSal, orégano y aceite al gusto', 'Agregamos agua a la olla y troceamos el pollo acompañado de una zanahoria entera pelada y colocamos a hervir.\r\nDejamos cocer durante 2 horas a fuego suave extrayendo la grasa de vez en cuando y reservamos la olla.\r\nLavamos y cortamos las verduras a gusto.\r\nPara darle más sabor puede saltear (tostar unos 7 minutos) las verduras en una sartén con un poco de aceite.\r\nEn la olla principal colocamos mitad de agua y mitad del caldo reservado del punto anterior y ponemos las verduras salteadas a hervir.\r\nSi cocinamos en olla a presión, 30 minutos bastan.\r\nRetiramos el pollo antes de que se deshaga y lo desmigamos.\r\nCuando ya comience a hervir, colocamos los fideos. Si es macarrón, tostar antes para que no quede blanco.\r\nRemover durante la cocción para evitar que se peguen los fideos.\r\nUnos 20 minutos antes de apagar, colocar la papa para que no se haga puré.\r\nAgregar orégano y sal a gusto.\r\nServir acompañado de huevo duro o queso rallado, y una llajwa a lo boliviano.', 1),
(7, 'Caldo de pollo', 'Caldo tradicional con pollo, verduras y fideos.', '9.00', '2 h', 'caldoPollo.jpeg', '1 pollo troceado\r\n1 zanahoria\r\n1 cebolla\r\n2 papas\r\nFideos o macarrones\r\nSal, orégano y aceite al gusto', 'Agregamos agua a la olla y troceamos el pollo acompañado de una zanahoria entera pelada y colocamos a hervir.\r\nDejamos cocer durante 2 horas a fuego suave extrayendo la grasa de vez en cuando y reservamos la olla.\r\nLavamos y cortamos las verduras a gusto.\r\nPara darle más sabor puede saltear (tostar unos 7 minutos) las verduras en una sartén con un poco de aceite.\r\nEn la olla principal colocamos mitad de agua y mitad del caldo reservado del punto anterior y ponemos las verduras salteadas a hervir.\r\nSi cocinamos en olla a presión, 30 minutos bastan.\r\nRetiramos el pollo antes de que se deshaga y lo desmigamos.\r\nCuando ya comience a hervir, colocamos los fideos. Si es macarrón, tostar antes para que no quede blanco.\r\nRemover durante la cocción para evitar que se peguen los fideos.\r\nUnos 20 minutos antes de apagar, colocar la papa para que no se haga puré.\r\nAgregar orégano y sal a gusto.\r\nServir acompañado de huevo duro o queso rallado, y una llajwa a lo boliviano.', 1),
(8, 'Picante de pollo', 'Plato tradicional con pollo en salsa picante de ají colorado.', '18.00', '1 h', 'picante.jpeg', '1 pollo troceado\r\n2 cebollas\r\n2 tomates\r\nAjí colorado molido\r\nComino, sal, pimienta, ajo y limón\r\nArvejas, papas, arroz y chuño para acompañar', 'Sofreír el pollo y reservar. Al sofreír, añadir sal, comino, pimienta, ajo y jugo de limón. Dejar dorar y reservar.\r\nEn una olla con aceite, sofreír la cebolla hasta que caramelice. Añadir el ají licuado y cocinar hasta que tome un tono oscuro.\r\nAgregar el tomate y cocinar por 5 minutos más. Añadir 5 tazas de agua o caldo y dejar hervir 10 minutos.\r\nAgregar las presas de pollo, arvejas, tallos de perejil y sazonador al gusto. Rectificar sal y dejar cocer 15 minutos.\r\nServir con papa entera, chuño puthi, arroz graneado y ensalada de tomate con cebolla (zarza).', 2),
(9, 'Falso conejo', 'Plato boliviano de carne empanizada con salsa de ají amarillo.', '20.00', '1 h', 'falso.jpeg', '500 g de carne de res\r\n1 cebolla\r\nAjí amarillo\r\nAjo, pimienta, comino y orégano\r\nPan molido para empanizar\r\nPapas, arvejas, tomate, perejil y cebolla para la salsa', 'Picar menuda la cebolla y freírla en poco aceite hasta que esté transparente.\r\nAñadir el ají amarillo, ajo, pimienta, comino y orégano, y cocinar por 5 minutos.\r\nAgregar las arvejas y 4 tazas de agua, dejando cocer hasta que estén suaves.\r\nCortar la carne en filetes, empanizar con pan molido y freír.\r\nAñadir los filetes fritos al guisado y dejar cocer de 5 a 10 minutos.\r\nPreparar una salsa con cebolla en pluma, tomate picado, sal y aceite.\r\nServir el falso conejo con papas, salsa encima y perejil picado al gusto.', 2);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
