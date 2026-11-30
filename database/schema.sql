-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: curso_livre
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `aluno`
--

DROP TABLE IF EXISTS `aluno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno` (
  `ID_ALUNO` int NOT NULL AUTO_INCREMENT,
  `NOME` varchar(100) NOT NULL,
  `CPF` varchar(11) NOT NULL,
  `EMAIL` varchar(255) DEFAULT NULL,
  `TELEFONE` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`ID_ALUNO`),
  UNIQUE KEY `CPF` (`CPF`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno`
--

LOCK TABLES `aluno` WRITE;
/*!40000 ALTER TABLE `aluno` DISABLE KEYS */;
/*!40000 ALTER TABLE `aluno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `frequencias`
--

DROP TABLE IF EXISTS `frequencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `frequencias` (
  `ID_FREQUENCIA` int NOT NULL AUTO_INCREMENT,
  `ID_MATRICULAS` int NOT NULL,
  `DATA_AULA` date NOT NULL,
  `PRESENTE` tinyint(1) DEFAULT '0',
  `OBSERVACAO` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_FREQUENCIA`),
  KEY `FK_FREQUENCIA_MATRICULA` (`ID_MATRICULAS`),
  CONSTRAINT `FK_FREQUENCIA_MATRICULA` FOREIGN KEY (`ID_MATRICULAS`) REFERENCES `matriculas` (`ID_MATRICULAS`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `frequencias`
--

LOCK TABLES `frequencias` WRITE;
/*!40000 ALTER TABLE `frequencias` DISABLE KEYS */;
/*!40000 ALTER TABLE `frequencias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matriculas`
--

DROP TABLE IF EXISTS `matriculas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matriculas` (
  `ID_MATRICULAS` int NOT NULL AUTO_INCREMENT,
  `ID_ALUNO` int NOT NULL,
  `DATA_MATRICULA` date NOT NULL,
  `STATUS_MATRICULA` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`ID_MATRICULAS`),
  KEY `FK_MATRICULA_ALUNO` (`ID_ALUNO`),
  CONSTRAINT `FK_MATRICULA_ALUNO` FOREIGN KEY (`ID_ALUNO`) REFERENCES `aluno` (`ID_ALUNO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matriculas`
--

LOCK TABLES `matriculas` WRITE;
/*!40000 ALTER TABLE `matriculas` DISABLE KEYS */;
/*!40000 ALTER TABLE `matriculas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matriculasturma`
--

DROP TABLE IF EXISTS `matriculasturma`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matriculasturma` (
  `ID_MATRICULA` int NOT NULL,
  `ID_TURMA` int NOT NULL,
  PRIMARY KEY (`ID_MATRICULA`,`ID_TURMA`),
  KEY `FK_MT_TURMA` (`ID_TURMA`),
  CONSTRAINT `FK_MT_MATRICULA` FOREIGN KEY (`ID_MATRICULA`) REFERENCES `matriculas` (`ID_MATRICULAS`) ON DELETE CASCADE,
  CONSTRAINT `FK_MT_TURMA` FOREIGN KEY (`ID_TURMA`) REFERENCES `turmas` (`ID_TURMA`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matriculasturma`
--

LOCK TABLES `matriculasturma` WRITE;
/*!40000 ALTER TABLE `matriculasturma` DISABLE KEYS */;
/*!40000 ALTER TABLE `matriculasturma` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagamentos`
--

DROP TABLE IF EXISTS `pagamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagamentos` (
  `ID_PAGAMENTO` int NOT NULL AUTO_INCREMENT,
  `ID_MATRICULAS` int NOT NULL,
  `VALOR_CURSO` decimal(10,2) NOT NULL,
  `DATA_PAGAMENTO` date DEFAULT NULL,
  `DATA_VENCIMENTO` date DEFAULT NULL,
  `TIPO_PAGAMENTO` varchar(50) DEFAULT NULL,
  `STATUS` varchar(30) DEFAULT NULL,
  `TOTAL_PARCELAS` int DEFAULT NULL,
  PRIMARY KEY (`ID_PAGAMENTO`),
  KEY `FK_PAGAMENTO_MATRICULA` (`ID_MATRICULAS`),
  CONSTRAINT `FK_PAGAMENTO_MATRICULA` FOREIGN KEY (`ID_MATRICULAS`) REFERENCES `matriculas` (`ID_MATRICULAS`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagamentos`
--

LOCK TABLES `pagamentos` WRITE;
/*!40000 ALTER TABLE `pagamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pagamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turmas`
--

DROP TABLE IF EXISTS `turmas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turmas` (
  `ID_TURMA` int NOT NULL AUTO_INCREMENT,
  `NOME_CURSO` varchar(100) NOT NULL,
  `IDIOMA` varchar(50) DEFAULT NULL,
  `HORARIO_INICIO` time DEFAULT NULL,
  `HORARIO_TERMINO` time DEFAULT NULL,
  `CAPACIDADE` int DEFAULT NULL,
  `ID_PROFESSOR` int DEFAULT NULL,
  `DATA_INICIO` datetime DEFAULT NULL,
  `DATA_TERMINO` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_TURMA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turmas`
--

LOCK TABLES `turmas` WRITE;
/*!40000 ALTER TABLE `turmas` DISABLE KEYS */;
/*!40000 ALTER TABLE `turmas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-25 17:14:32
