-- phpMyAdmin SQL Dump
-- version 4.9.7
-- https://www.phpmyadmin.net/
--
-- Хост: localhost
-- Время создания: Ноя 03 2022 г., 15:37
-- Версия сервера: 5.7.33-36
-- Версия PHP: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `dbflink-design`
--

-- --------------------------------------------------------

--
-- Структура таблицы `clubs`
--

CREATE TABLE `clubs` (
  `club_id` int(11) NOT NULL,
  `active` tinyint(1) DEFAULT '1',
  `name_ru` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `name_en` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `city_ru` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `city_en` varchar(255) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Дамп данных таблицы `clubs`
--

INSERT INTO `clubs` (`club_id`, `active`, `name_ru`, `name_en`, `city_ru`, `city_en`) VALUES
(1, 1, 'ХК Витязь', 'Vityaz', 'Москва', 'Moscow'),
(2, 1, 'ХК СКА', 'SKA', 'Санкт-Петербург', 'Saint petersburg'),
(3, 1, 'ХК Сочи', 'Sochy', 'Сочи', 'Sochy'),
(4, 1, 'ХК Спартак', 'Spartak', 'Московская область', 'Moscow region'),
(5, 1, 'Торпедо', 'Torpedo', 'Нижний новгород', 'Nizhniy Novgorod');

-- --------------------------------------------------------

--
-- Структура таблицы `clubs_n_players`
--

CREATE TABLE `clubs_n_players` (
  `club_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Дамп данных таблицы `clubs_n_players`
--

INSERT INTO `clubs_n_players` (`club_id`, `player_id`) VALUES
(1, 6),
(2, 5),
(3, 4),
(3, 3),
(2, 2),
(2, 3),
(4, 6),
(5, 5);

-- --------------------------------------------------------

--
-- Структура таблицы `players`
--

CREATE TABLE `players` (
  `id` int(11) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `fio_ru` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `fio_en` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `weight` int(3) NOT NULL,
  `height` int(3) NOT NULL,
  `number` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Дамп данных таблицы `players`
--

INSERT INTO `players` (`id`, `active`, `fio_ru`, `fio_en`, `weight`, `height`, `number`) VALUES
(1, 1, 'Хайруллин Марат', 'Khairullin Marat', 83, 183, 61),
(2, 1, 'Ткачёв Владимир', 'Tkachyov Vladimir', 72, 177, 19),
(3, 1, 'Волков Константин ', 'Konstantin Volkov', 100, 192, 90),
(4, 1, 'Мёрфи Тревор ', 'Murphy Trevor', 82, 179, 8),
(5, 1, 'Абдуллаев Максим ', 'Abdullayev Maxim', 86, 196, 85),
(6, 1, 'Ибатуллин Руслан ', 'Ibatullin Ruslan ', 79, 178, 11);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `clubs`
--
ALTER TABLE `clubs`
  ADD PRIMARY KEY (`club_id`),
  ADD UNIQUE KEY `club_id` (`club_id`);

--
-- Индексы таблицы `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `clubs`
--
ALTER TABLE `clubs`
  MODIFY `club_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `players`
--
ALTER TABLE `players`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
