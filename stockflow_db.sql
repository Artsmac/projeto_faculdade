-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: stockflow_db
-- ------------------------------------------------------
-- Server version	5.5.5-10.11.16-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tb_ajustes_auditoria`
--

DROP TABLE IF EXISTS `tb_ajustes_auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_ajustes_auditoria` (
  `id_ajuste` int(11) NOT NULL AUTO_INCREMENT,
  `id_produto` int(11) NOT NULL,
  `id_gerente` int(11) NOT NULL,
  `quantidade_contada` int(11) NOT NULL,
  `justificativa` text NOT NULL,
  `data_hora` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_ajuste`),
  KEY `id_produto` (`id_produto`),
  KEY `id_gerente` (`id_gerente`),
  CONSTRAINT `tb_ajustes_auditoria_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `tb_produtos` (`id_produto`),
  CONSTRAINT `tb_ajustes_auditoria_ibfk_2` FOREIGN KEY (`id_gerente`) REFERENCES `tb_usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_ajustes_auditoria`
--

LOCK TABLES `tb_ajustes_auditoria` WRITE;
/*!40000 ALTER TABLE `tb_ajustes_auditoria` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_ajustes_auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_entradas`
--

DROP TABLE IF EXISTS `tb_entradas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_entradas` (
  `id_entrada` int(11) NOT NULL AUTO_INCREMENT,
  `id_produto` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `numero_lote_nf` varchar(50) DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `data_hora` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_entrada`),
  KEY `id_produto` (`id_produto`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `tb_entradas_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `tb_produtos` (`id_produto`),
  CONSTRAINT `tb_entradas_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_entradas`
--

LOCK TABLES `tb_entradas` WRITE;
/*!40000 ALTER TABLE `tb_entradas` DISABLE KEYS */;
INSERT INTO `tb_entradas` VALUES (1,1,1,15,NULL,'COMPRA PARA FABRICAÇÃO','2026-11-28 16:56:06'),(2,1,16,20,'ABCD123','Compra / Reposição','2026-12-04 20:06:38');
/*!40000 ALTER TABLE `tb_entradas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_lotes`
--

DROP TABLE IF EXISTS `tb_lotes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_lotes` (
  `id_lote` int(11) NOT NULL AUTO_INCREMENT,
  `id_produto` int(11) NOT NULL,
  `numero_lote` varchar(50) NOT NULL,
  `data_validade` date DEFAULT NULL,
  `quantidade_inicial` int(11) NOT NULL,
  `quantidade_disponivel` int(11) NOT NULL,
  `data_entrada` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_lote`),
  KEY `idx_lote_produto_validade` (`id_produto`,`data_validade`),
  CONSTRAINT `fk_lotes_produto` FOREIGN KEY (`id_produto`) REFERENCES `tb_produtos` (`id_produto`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_lotes`
--

LOCK TABLES `tb_lotes` WRITE;
/*!40000 ALTER TABLE `tb_lotes` DISABLE KEYS */;
INSERT INTO `tb_lotes` VALUES (1,1,'LOTE-INICIAL',NULL,35,35,'2026-12-06 10:23:46'),(2,3,'LOTE-INICIAL',NULL,5,5,'2026-12-06 10:23:46'),(3,4,'LOTE-INICIAL','2026-12-30',27,27,'2026-12-06 10:23:46');
/*!40000 ALTER TABLE `tb_lotes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_produtos`
--

DROP TABLE IF EXISTS `tb_produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_produtos` (
  `id_produto` int(11) NOT NULL AUTO_INCREMENT,
  `sku` varchar(50) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `localizacao` varchar(50) DEFAULT NULL,
  `unidade_medida` varchar(20) NOT NULL DEFAULT 'un',
  `preco_custo` decimal(10,2) NOT NULL,
  `preco_venda` decimal(10,2) NOT NULL,
  `estoque_atual` int(11) NOT NULL DEFAULT 0,
  `estoque_minimo` int(11) NOT NULL DEFAULT 0,
  `data_validade` date DEFAULT NULL,
  PRIMARY KEY (`id_produto`),
  UNIQUE KEY `sku` (`sku`),
  CONSTRAINT `chk_estoque_nao_negativo` CHECK (`estoque_atual` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_produtos`
--

LOCK TABLES `tb_produtos` WRITE;
/*!40000 ALTER TABLE `tb_produtos` DISABLE KEYS */;
INSERT INTO `tb_produtos` VALUES (1,'001','FARINHA DE TRIGO 25KG','INSUMOS','PALETE - A','KG',101.23,120.00,35,5,NULL),(2,'002','FERMENTO BIOLOGICO INSTANTANEO 500GR','INSUMOS','PRATELEIRA - C','UN',23.25,30.00,0,5,NULL),(3,'003','REFORÇADOR DE TRIGO 4KG','INSUMOS','PRATELEIRA - D','KG',48.00,55.00,5,1,NULL),(4,'004','IGOURTE NATURAL 180G','MERCEARIA','FREEZER 1','UN',3.00,6.00,27,10,'2026-12-30');
/*!40000 ALTER TABLE `tb_produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_saidas`
--

DROP TABLE IF EXISTS `tb_saidas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_saidas` (
  `id_saida` int(11) NOT NULL AUTO_INCREMENT,
  `id_produto` int(11) NOT NULL,
  `id_lote` int(11) DEFAULT NULL,
  `id_usuario` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `motivo` varchar(255) NOT NULL,
  `data_hora` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_saida`),
  KEY `fk_entradas_produto` (`id_produto`),
  KEY `fk_entradas_usuario` (`id_usuario`),
  KEY `fk_saidas_lote` (`id_lote`),
  CONSTRAINT `fk_entradas_produto` FOREIGN KEY (`id_produto`) REFERENCES `tb_produtos` (`id_produto`),
  CONSTRAINT `fk_entradas_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`),
  CONSTRAINT `fk_saidas_lote` FOREIGN KEY (`id_lote`) REFERENCES `tb_lotes` (`id_lote`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_saidas`
--

LOCK TABLES `tb_saidas` WRITE;
/*!40000 ALTER TABLE `tb_saidas` DISABLE KEYS */;
INSERT INTO `tb_saidas` VALUES (1,4,NULL,16,3,'VENDA BALCÃO','2026-12-04 20:08:44');
/*!40000 ALTER TABLE `tb_saidas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_usuarios`
--

DROP TABLE IF EXISTS `tb_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `perfil_acesso` enum('Estoquista','Vendedor','Gerente') NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_usuarios`
--

LOCK TABLES `tb_usuarios` WRITE;
/*!40000 ALTER TABLE `tb_usuarios` DISABLE KEYS */;
INSERT INTO `tb_usuarios` VALUES (1,'Carlos Souza','carlos.souza@empresa.com.br','scrypt:32768:8:1$drQuKn078AxUgnjc$6371210332d9ef7214788bfef2ddaad3f63b64c71e2ece98bdfcbbbacff95e352addc4f8da7104cefc716b6fe11db9229c1c8c1af3282014e71904c1142fa430','Gerente'),(2,'Vera Lima','vera.lima@empresa.com.br','scrypt:32768:8:1$drQuKn078AxUgnjc$6371210332d9ef7214788bfef2ddaad3f63b64c71e2ece98bdfcbbbacff95e352addc4f8da7104cefc716b6fe11db9229c1c8c1af3282014e71904c1142fa430','Vendedor'),(3,'Marcos Silva','marcos.silva@empresa.com.br','scrypt:32768:8:1$drQuKn078AxUgnjc$6371210332d9ef7214788bfef2ddaad3f63b64c71e2ece98bdfcbbbacff95e352addc4f8da7104cefc716b6fe11db9229c1c8c1af3282014e71904c1142fa430','Estoquista'),(16,'Arthur Maciel','arthur.omaciel@icloud.com','scrypt:32768:8:1$JSWbK4ogbtqm7AKi$aa920065f15522e54cab60e4efaf41df052fd97ffa2b472b8412fe4b4ddb8c9a228d0fd6d685298c7db91d3de2d87c14299aec80de7e891a551b753d03dea8b6','Gerente'),(20,'VITOR','vitor@empresa.com.br','scrypt:32768:8:1$Yq6aUPcbIN8VLIeF$6853760983721ac5f9f585cb22d7dd0e0cb18ea21a3b639e8ca160c53840b114e1e9259eb8aba78fade13d2db2c5aa0958393a573d82928a1e96260e86fe07d0','Estoquista');
/*!40000 ALTER TABLE `tb_usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 15:41:26
