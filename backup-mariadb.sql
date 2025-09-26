-- --------------------------------------------------------
-- Servidor:                     127.0.0.1
-- Versão do servidor:           10.4.32-MariaDB - mariadb.org binary distribution
-- OS do Servidor:               Win64
-- HeidiSQL Versão:              12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Copiando estrutura do banco de dados para bolos
DROP DATABASE IF EXISTS `bolos`;
CREATE DATABASE IF NOT EXISTS `bolos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `bolos`;

-- Copiando estrutura para tabela bolos.categorias
DROP TABLE IF EXISTS `categorias`;
CREATE TABLE IF NOT EXISTS `categorias` (
  `categoria_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  `posicao` tinyint(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`categoria_id`),
  UNIQUE KEY `nome` (`nome`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela bolos.categorias: ~9 rows (aproximadamente)
INSERT INTO `categorias` (`categoria_id`, `nome`, `posicao`) VALUES
	(1, 'Nossos Bolos', 1),
	(2, 'Bolo Baby', 3),
	(3, 'Mini Bolos', 2),
	(4, 'Bolos Recheados', 4),
	(5, 'Bolo Caseiro no Pote', 5),
	(6, 'Gelados', 6),
	(7, 'Cucas e Tortas', 7),
	(8, 'Coberturas', 8),
	(9, 'Bolos Especiais', 9);

-- Copiando estrutura para tabela bolos.produtos
DROP TABLE IF EXISTS `produtos`;
CREATE TABLE IF NOT EXISTS `produtos` (
  `produto_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `categoria_id` int(10) unsigned NOT NULL,
  `descricao` varchar(500) NOT NULL,
  `ingredientes` varchar(500) NOT NULL,
  `preco_venda` decimal(12,2) unsigned NOT NULL,
  `gluten` enum('0','1') NOT NULL,
  `lactose` enum('0','1') NOT NULL,
  `alergenicos` enum('0','1') NOT NULL,
  PRIMARY KEY (`produto_id`),
  UNIQUE KEY `nome` (`nome`),
  KEY `FK_produtos_categorias` (`categoria_id`),
  CONSTRAINT `FK_produtos_categorias` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`categoria_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela bolos.produtos: ~5 rows (aproximadamente)
INSERT INTO `produtos` (`produto_id`, `nome`, `categoria_id`, `descricao`, `ingredientes`, `preco_venda`, `gluten`, `lactose`, `alergenicos`) VALUES
	(1, 'Bolo Cappuccino', 1, 'Com uma textura marmorizada e aroma inconfundível, esta receita combina o café com o leite em um bolo perfeito!', 'Açúcar, ovo, farinha de trigo enriquecida com ferro e ácido fólico, óleo vegetal, iogurte natural integral, leite em pó integral, café solúvel e fermento químico (amido de milho, pirofosfato ácido de sódio, bicarbonato de sódio e carbonato de cálcio).', 28.00, '1', '1', '1'),
	(2, 'Bolo Piscina de Chocolate com Leitinho e Pistache', 1, 'Que tal combinar Pistache e Leitinho com o sabor do Chocolate? O resultado é uma piscina deliciosa e super charmosa!', 'Leite condensado, farinha de trigo enriquecida com ferro e ácido fólico, açúcar, água, creme de leite, leite em pó integral, margarina sem sal, óleo de soja, pasta sabor pistache, chocolate em pó, pistache, fermentos químicos (amido de milho, pirofosfato ácido de sódio, bicarbonato de sódio e carbonato de cálcio), amido de milho, achocolatado em pó e sal refinado.', 50.00, '1', '1', '1'),
	(4, 'Bolo de Iogurte com Pistache', 1, 'A combinação do nosso famoso Bolo de Iogurte com pedacinhos de pistache e uma cobertura especial de leite condensado e pistache.', 'Açúcar, farinha de trigo enriquecida com ferro e ácido fólico, ovo, iogurte natural integral, óleo vegetal, leite condensado, pistache e fermentos químicos amido de milho, pirofosfato ácido de sódio, bicarbonato de sódio e carbonato de cálcio.', 40.00, '1', '1', '1'),
	(5, 'Mini Bolo de Banana com Canela', 3, 'A união do delicioso sabor da banana com um toque de canela.', 'Banana, açúcar cristal, farinha de trigo com fermento enriquecida com ferro e ácido fólico, ovo, óleo vegetal, fermentos químicos, amido de milho, pirofosfato ácido de sódio, bicarbonato de sódio e carbonato de cálcio, açúcar refinado e canela em pó.', 11.00, '1', '0', '1'),
	(6, 'Bolo Pão de Mel', 4, 'Uma receita exclusiva do programa Bake Off! Além de ingredientes selecionados, este bolo é recheado com doce de leite e finalizado com cobertura de chocolate. Suas especiarias dão um toque a mais neste sabor especial.', 'Doce de leite (leite integral e/ou leite em pó integral reconstituído, açúcar, cloreto de sódio, lactose e conservador sorbato de potássio), farinha de trigo enriquecida com ferro e ácido fólico, leite integral, ovo, açúcar mascavo, açúcar, mel, chocolate em pó, óleo de soja, nozes, achocolatado em pó, gordura vegetal, creme de leite, canela em pó, fermentos químicos (amido de milho, pirofosfato ácido de sódio, bicarbonato de sódio e carbonato de cálcio), cravo da Índia e bicarbonato de sódio.', 60.00, '1', '1', '1');

-- Copiando estrutura para tabela bolos.usuarios
DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `usuario_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(32) NOT NULL,
  `foto` mediumblob DEFAULT NULL,
  PRIMARY KEY (`usuario_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela bolos.usuarios: ~3 rows (aproximadamente)
INSERT INTO `usuarios` (`usuario_id`, `nome`, `email`, `senha`, `foto`) VALUES
	(3, 'Admin', 'admin@lalacake.com.br', 'f92447e8daa44c3345b6b00905ba7589', NULL),
	(4, 'Laercio', 'laercio@lalacake.com.br', '3038012dad529e60978a64908849a301', NULL),
	(5, 'Suporte', 'suporte@lalacake.com.br', 'fa41690aefaa2eaefbfac023707b2fea', NULL),
	(8, 'Laercio', 'laercio.sa@gmail.com', 'fa41690aefaa2eaefbfac023707b2fea', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
