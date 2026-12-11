-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 12/12/2026 às 00:09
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
-- Banco de dados: `jumper_rpg`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `herois`
--

CREATE TABLE `herois` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `classe` varchar(50) NOT NULL,
  `raca` enum('humano','elfo','anão','Orc','Anjo','Demon','Bruxo','GodKiller') NOT NULL,
  `nivel` varchar(50) NOT NULL DEFAULT '0',
  `bio` text NOT NULL,
  `hp_maximo` int(11) NOT NULL,
  `hp_atual` int(11) NOT NULL DEFAULT 0,
  `avatar` varchar(255) DEFAULT 'avatar-atual.jpg',
  `ataque` int(11) NOT NULL DEFAULT 10,
  `defesa` int(11) NOT NULL DEFAULT 10,
  `usuario_id` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `herois`
--

INSERT INTO `herois` (`id`, `nome`, `classe`, `raca`, `nivel`, `bio`, `hp_maximo`, `hp_atual`, `avatar`, `ataque`, `defesa`, `usuario_id`, `criado_em`) VALUES
(3, 'Leywin', 'GodKiller', 'humano', '100', 'Era um rei que foi para outro mundo no corpo de uma criança.', 100, 100, 'uploads/avatar_3.jfif', 12, 29, 1, '2026-11-06 22:29:16'),
(11, 'Leywin', 'GodKiller', 'humano', '67', '', 100, 100, 'avatar-atual.jpg', 20, 22, 1, '2026-08-26 22:29:16'),
(12, 'Leywin', 'GodKiller', 'humano', '100', 'wadsad', 100, 100, 'avatar-atual.jpg', 20, 25, 1, '2026-08-17 22:29:16'),
(13, 'Leywin', 'GodKiller', 'humano', '99', 'wadsad', 100, 100, 'avatar-atual.jpg', 17, 18, 1, '2026-08-08 22:29:16'),
(14, 'arthur', 'GodKiller', 'humano', '100', 'dwadss', 199, 199, 'uploads/avatar_14.jpg', 13, 18, 1, '2026-07-30 22:29:16'),
(15, 'sasuke', 'aura', 'elfo', '99', 'dwasdas', 100, 100, 'avatar-atual.jpg', 22, 29, 1, '2026-12-03 22:29:16'),
(16, 'sasuke123', 'uchiha', 'Anjo', '67', 'irmao mato propria familia', 100, 100, 'avatar-atual.jpg', 26, 16, 1, '2026-11-24 22:29:16'),
(17, 'naruto', 'ninja', 'humano', '10', 'perdeu os pais, tem um demonio no corpo e quer ser hokage', 1000, 1000, 'uploads/avatar_17.jfif', 13, 25, 1, '2026-11-15 22:29:16'),
(18, 'vitaminaxxxxx', 'vitamina', 'Bruxo', '67', 'gosta de vitaminaxxx', 67, 67, 'avatar-atual.jpg', 19, 11, 1, '2026-11-06 22:29:16'),
(19, 'meliodas', 'god', 'humano', '99', 'asjkfbçsdfvs', 100, 100, 'uploads/avatar_19.png', 10, 10, 2, '2026-10-28 22:29:16'),
(20, 'Leywin123', 'GodKiller', 'anão', '12', 'hijeshgSEÇS', 100, 100, 'avatar-atual.jpg', 10, 10, 3, '2026-10-19 22:29:16'),
(21, 'anderson', 'mago', 'humano', '1.844684407371e17', 'aura', 100, 100, 'avatar-atual.jpg', 10, 10, 3, '2026-10-10 22:29:16'),
(22, 'mogga o beta do danilo', 'come o cu de danilo', 'elfo', '1', 'come o cu do danilo todo dia deixa ele todo arrebentado e humilha ele, ele pega depressão e se mata de tanto q eu ja comi o cu dele nao consegue mais segurar propria merda', 1, 1, 'avatar-atual.jpg', 10, 10, 3, '2026-10-01 22:29:16'),
(23, 'estrupa o danilo', 'estruprador', 'humano', '1', 'vingar filho', 1, 1, 'avatar-atual.jpg', 10, 10, 3, '2026-09-22 22:29:16');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens`
--

CREATE TABLE `itens` (
  `id` int(11) NOT NULL,
  `heroi_id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('Arma','Armadura','Acessório','Poção') NOT NULL,
  `bonus_ataque` int(11) NOT NULL DEFAULT 0,
  `bonus_defesa` int(11) NOT NULL DEFAULT 0,
  `quantidade` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `itens`
--

INSERT INTO `itens` (`id`, `heroi_id`, `nome`, `tipo`, `bonus_ataque`, `bonus_defesa`, `quantidade`) VALUES
(7, 3, 'Espada longa', 'Arma', 15, 0, 1),
(8, 3, 'Escudo de ferro', 'Armadura', 0, 10, 1),
(9, 3, 'Poção de vida', 'Poção', 0, 0, 3),
(10, 18, 'colar', 'Acessório', 67, 42, 23),
(11, 18, 'colar', 'Acessório', 67, 42, 23),
(12, 18, 'colar', 'Acessório', 67, 42, 23),
(13, 18, 'colar', 'Acessório', 67, 42, 23),
(14, 18, 'colar', 'Acessório', 67, 42, 23),
(15, 17, 'kunai', 'Arma', 67, 0, 6),
(16, 17, '6 caminhos', 'Armadura', 10, 1000, 1),
(17, 3, 'A balada da aurora', 'Arma', 1000000, 0, 1),
(18, 21, '6 caminhos', 'Armadura', 1000000, 100000, 10000000);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `nick` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `senha_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `nick`, `email`, `senha_hash`) VALUES
(1, 'Anderson', 'Leywin', 'anderdopagodin@gmail.com', '$2y$10$k6Lo2ubE5jhR1Pwkq8z98egcgoLYW0fsaWSGceS8zkgfIRX0bftQ6'),
(2, 'naruto123', 'ander000123', 'joseeduardoturmena8@gmail.com', '$2y$10$elpHX2Sy18oQrhjmCFiWjOQIChESPZkLdFthYSHHtmv6O7HVV9JO2'),
(3, 'Leywin', 'anderson', 'andersonlamero2000@gmail.com', '$2y$10$.GZXwkpew0jGj23rPZobKOS5f07FZMzT7vtCB/EtvpjMok3LeEIVS');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `herois`
--
ALTER TABLE `herois`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `itens`
--
ALTER TABLE `itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `heroi_id` (`heroi_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `herois`
--
ALTER TABLE `herois`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `itens`
--
ALTER TABLE `itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `herois`
--
ALTER TABLE `herois`
  ADD CONSTRAINT `herois_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `itens`
--
ALTER TABLE `itens`
  ADD CONSTRAINT `itens_ibfk_1` FOREIGN KEY (`heroi_id`) REFERENCES `herois` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
