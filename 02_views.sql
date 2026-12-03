-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2026 às 01:54
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `ensino médio`
--

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_boletim_geral`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_boletim_geral` (
`id_matricula` int(11)
,`ra` varchar(15)
,`nome_aluno` varchar(120)
,`status_aluno` varchar(20)
,`serie` smallint(6)
,`turno` varchar(15)
,`ano_letivo` smallint(6)
,`historia` decimal(4,2)
,`geografia` decimal(4,2)
,`matematica` decimal(4,2)
,`ciencia` decimal(4,2)
,`media_geral` decimal(8,2)
,`situacao_final` varchar(26)
);

-- --------------------------------------------------------

--
-- Estrutura para view `vw_boletim_geral`
--
DROP TABLE IF EXISTS `vw_boletim_geral`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_boletim_geral`  AS SELECT `m`.`id_matricula` AS `id_matricula`, `a`.`ra` AS `ra`, `a`.`nome` AS `nome_aluno`, `a`.`status` AS `status_aluno`, `t`.`serie` AS `serie`, `t`.`turno` AS `turno`, `t`.`ano_letivo` AS `ano_letivo`, `n`.`historia` AS `historia`, `n`.`geografia` AS `geografia`, `n`.`matematica` AS `matematica`, `n`.`ciencia` AS `ciencia`, round((coalesce(`n`.`historia`,0) + coalesce(`n`.`geografia`,0) + coalesce(`n`.`matematica`,0) + coalesce(`n`.`ciencia`,0)) / 4,2) AS `media_geral`, CASE WHEN round((coalesce(`n`.`historia`,0) + coalesce(`n`.`geografia`,0) + coalesce(`n`.`matematica`,0) + coalesce(`n`.`ciencia`,0)) / 4,2) >= 6.00 THEN 'Aprovado' ELSE 'Em Recuperação / Reprovado' END AS `situacao_final` FROM (((`matricula` `m` join `aluno` `a` on(`m`.`id_aluno` = `a`.`id_aluno`)) join `turma` `t` on(`m`.`id_turma` = `t`.`id_turma`)) left join `notas` `n` on(`m`.`id_matricula` = `n`.`id_matricula`)) ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
