CREATE DATABASE  IF NOT EXISTS `Insight_Places` /*!40100 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `Insight_Places`;
-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: localhost    Database: Insight_Places
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Dumping routines for database 'Insight_Places'
--
/*!50003 DROP PROCEDURE IF EXISTS `calcular_total_diarias` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `calcular_total_diarias`(
	inicio DATE,
    fim DATE,
    preco_diaria DECIMAL(10, 2),
    INOUT total DECIMAL(10, 2)
)
BEGIN
	DECLARE qtd_dias INT DEFAULT 0;
    SET qtd_dias = (SELECT DATEDIFF(fim, inicio));
    SET total = qtd_dias * preco_diaria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `cursor_procedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `cursor_procedure`()
BEGIN
	DECLARE fim_iterator INTEGER DEFAULT 0;
    DECLARE nome_tmp VARCHAR(100);
    DECLARE email VARCHAR(100);
    -- DECLARE iterator CURSOR FOR SELECT nome FROM lista_nomes;
    DECLARE iterator CURSOR FOR SELECT nome, contato FROM clientes LIMIT 5;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fim_iterator = 1;
    
	OPEN iterator;
    FETCH iterator INTO nome_tmp, email;
    WHILE fim_iterator = 0 DO
		SELECT nome_tmp, email;
		FETCH iterator INTO nome_tmp, email;
    END WHILE;
    CLOSE iterator;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `data_hora` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `data_hora`()
BEGIN
	declare data_hora datetime default current_timestamp();-- localtimestamp();
    select data_hora;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `hello_world` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `hello_world`()
BEGIN
	-- SELECT 'HELLO WORLD!';
    DECLARE msg char(20) default 'HELLO WORLD!!!';
    select msg;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_com_case_procedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `insert_com_case_procedure`(
	reserva_id VARCHAR(20),
    cliente_nome VARCHAR(200),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    fim DATE,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE qtd_dias INT DEFAULT 0;
    DECLARE preco_final DECIMAL(10, 2);
    DECLARE id VARCHAR(10);
    DECLARE repeticoes INT DEFAULT 0;
    DECLARE msg VARCHAR(200);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT msg;
	END;
    SET qtd_dias = (SELECT DATEDIFF(fim, inicio));
    SET preco_final = qtd_dias * preco_diaria;
    
    SET repeticoes = (SELECT COUNT(*) FROM clientes WHERE nome = cliente_nome);
    CASE repeticoes
    WHEN 1 THEN
		SET id = (SELECT cliente_id FROM clientes WHERE nome = cliente_nome);
		INSERT INTO reservas VALUES (
			reserva_id, id, hospedagem_id, inicio, fim, preco_final
		);
		SET msg = 'Reserva cadastrada com sucesso!';
		SELECT msg;
	WHEN 0 THEN
		SET msg = 'ERRO: NOME NÃO CADASTRADO COMO CLIENTE';
        SELECT msg;
	ELSE
		SET msg = 'ERRO: NOME COM VÁRIOS CADASTROS DE CLIENTE';
        SELECT msg;
	END CASE;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_com_case_procedure2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `insert_com_case_procedure2`(
	reserva_id VARCHAR(20),
    cliente_nome VARCHAR(200),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    fim DATE,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE qtd_dias INT DEFAULT 0;
    DECLARE preco_final DECIMAL(10, 2);
    DECLARE id VARCHAR(10);
    DECLARE repeticoes INT DEFAULT 0;
    DECLARE msg VARCHAR(200);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT msg;
	END;
    SET qtd_dias = (SELECT DATEDIFF(fim, inicio));
    SET preco_final = qtd_dias * preco_diaria;
    
    SET repeticoes = (SELECT COUNT(*) FROM clientes WHERE nome = cliente_nome);
    CASE
    WHEN repeticoes = 1 THEN
		SET id = (SELECT cliente_id FROM clientes WHERE nome = cliente_nome);
		INSERT INTO reservas VALUES (
			reserva_id, id, hospedagem_id, inicio, fim, preco_final
		);
		SET msg = 'Reserva cadastrada com sucesso!';
		SELECT msg;
	WHEN repeticoes = 0 THEN
		SET msg = 'ERRO: NOME NÃO CADASTRADO COMO CLIENTE';
        SELECT msg;
	WHEN repeticoes > 1 THEN
		SET msg = 'ERRO: NOME COM VÁRIOS CADASTROS DE CLIENTE';
        SELECT msg;
	END CASE;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_com_if_procedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `insert_com_if_procedure`(
	reserva_id VARCHAR(20),
    cliente_nome VARCHAR(200),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    fim DATE,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE qtd_dias INT DEFAULT 0;
    DECLARE preco_final DECIMAL(10, 2);
    DECLARE id VARCHAR(10);
    DECLARE repeticoes INT DEFAULT 0;
    DECLARE msg VARCHAR(200);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT msg;
	END;
    SET qtd_dias = (SELECT DATEDIFF(fim, inicio));
    SET preco_final = qtd_dias * preco_diaria;
    
    SET repeticoes = (SELECT COUNT(*) FROM clientes WHERE nome = cliente_nome);
    IF repeticoes = 1 THEN
		SET id = (SELECT cliente_id FROM clientes WHERE nome = cliente_nome);
		INSERT INTO reservas VALUES (
			reserva_id, id, hospedagem_id, inicio, fim, preco_final
		);
		SET msg = 'Reserva cadastrada com sucesso!';
		SELECT msg;
	ELSEIF repeticoes = 0 THEN
		SET msg = 'ERRO: NOME NÃO CADASTRADO COMO CLIENTE';
        SELECT msg;
	ELSE
		SET msg = 'ERRO: NOME COM VÁRIOS CADASTROS DE CLIENTE';
        SELECT msg;
	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_reserva_procedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `insert_reserva_procedure`(
	reserva_id VARCHAR(20),
    cliente_id VARCHAR(20),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    fim DATE,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE qtd_dias INT DEFAULT 0;
    DECLARE preco_final DECIMAL(10, 2);
    DECLARE error_msg VARCHAR(100);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET error_msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT error_msg;
	END;
    SET qtd_dias = (SELECT DATEDIFF(fim, inicio));
    SET preco_final = qtd_dias * preco_diaria;
    
	INSERT INTO reservas VALUES (
		reserva_id, cliente_id, hospedagem_id, inicio, fim, preco_final
	);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `listar_clientes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `listar_clientes`()
BEGIN
	SELECT nome, contato FROM clientes;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `lista_procedures` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `lista_procedures`(lista VARCHAR(1000))
BEGIN
	DECLARE lista_temporaria VARCHAR(1000);
    DECLARE posicao_virgula INTEGER;
    DECLARE nome VARCHAR(100);
    SET lista_temporaria = lista;
    WHILE INSTR(lista_temporaria, ',') > 0 DO
		SET posicao_virgula = INSTR(lista_temporaria, ',');
        SET nome =  LEFT(lista_temporaria, posicao_virgula - 1);
        INSERT INTO lista_nomes VALUES (nome);
        SET lista_temporaria = SUBSTRING(lista_temporaria, posicao_virgula + 1);
    END WHILE;
    SET lista_temporaria = TRIM(lista_temporaria);
	IF lista_temporaria <> '' THEN
		INSERT INTO lista_nomes VALUES (lista_temporaria);
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `manipulacao_datas_procedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `manipulacao_datas_procedure`(
	reserva_id VARCHAR(20),
    cliente_nome VARCHAR(200),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    qtd_dias INTEGER,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE fim DATE;
    DECLARE preco_final DECIMAL(10, 2);
    DECLARE id VARCHAR(10);
    DECLARE repeticoes INT DEFAULT 0;
    DECLARE msg VARCHAR(200);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT msg;
	END;
    SET fim = (SELECT inicio + INTERVAL qtd_dias DAY);
    SET preco_final = qtd_dias * preco_diaria;
    
    SET repeticoes = (SELECT COUNT(*) FROM clientes WHERE nome = cliente_nome);
    CASE
    WHEN repeticoes = 1 THEN
		SET id = (SELECT cliente_id FROM clientes WHERE nome = cliente_nome);
		INSERT INTO reservas VALUES (
			reserva_id, id, hospedagem_id, inicio, fim, preco_final
		);
		SET msg = 'Reserva cadastrada com sucesso!';
		SELECT msg;
	WHEN repeticoes = 0 THEN
		SET msg = 'ERRO: NOME NÃO CADASTRADO COMO CLIENTE';
        SELECT msg;
	WHEN repeticoes > 1 THEN
		SET msg = 'ERRO: NOME COM VÁRIOS CADASTROS DE CLIENTE';
        SELECT msg;
	END CASE;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `manipulacao_dias_procedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `manipulacao_dias_procedure`(
	reserva_id VARCHAR(20),
    cliente_nome VARCHAR(200),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    qtd_dias INTEGER,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE fim DATE;
    DECLARE preco_final DECIMAL(10, 2);
    DECLARE id VARCHAR(10);
    DECLARE repeticoes INT DEFAULT 0;
    DECLARE dias_pagos INTEGER DEFAULT 0;
    DECLARE i INTEGER DEFAULT 0;
    DECLARE msg VARCHAR(200);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT msg;
	END;
    
    SET fim = (SELECT inicio + INTERVAL qtd_dias DAY);
    WHILE i < qtd_dias
    DO
		IF (SELECT DAYOFWEEK((SELECT inicio + INTERVAL i DAY))) <> 1 AND (SELECT DAYOFWEEK((SELECT inicio + INTERVAL i DAY))) <> 7 THEN
        	SET dias_pagos = dias_pagos + 1;
            SET msg = (SELECT DAYOFWEEK((SELECT inicio + INTERVAL i DAY)));
		END IF;
        SET i = i + 1;
    END WHILE;
    SET preco_final = dias_pagos * preco_diaria;
    
    SET repeticoes = (SELECT COUNT(*) FROM clientes WHERE nome = cliente_nome);
    CASE
    WHEN repeticoes = 1 THEN
		SET id = (SELECT cliente_id FROM clientes WHERE nome = cliente_nome);
		INSERT INTO reservas VALUES (
			reserva_id, id, hospedagem_id, inicio, fim, preco_final
		);
		-- SET msg = 'Reserva cadastrada com sucesso!';
		SELECT msg;
	WHEN repeticoes = 0 THEN
		SET msg = 'ERRO: NOME NÃO CADASTRADO COMO CLIENTE';
        SELECT msg;
	WHEN repeticoes > 1 THEN
		SET msg = 'ERRO: NOME COM VÁRIOS CADASTROS DE CLIENTE';
        SELECT msg;
	END CASE;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `next_reserva_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `next_reserva_id`(INOUT next_id VARCHAR(100))
BEGIN
	SET next_id = (SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR) FROM reservas);
    SELECT next_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `procedure_com_subprocedure` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `procedure_com_subprocedure`(
	cliente_nome VARCHAR(200),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    fim DATE,
    preco_diaria DECIMAL(10, 2)
)
BEGIN
	DECLARE total DECIMAL(10, 2);
    DECLARE id VARCHAR(10);
    DECLARE reserva_id VARCHAR(100);
    DECLARE repeticoes INT DEFAULT 0;
    DECLARE msg VARCHAR(200);
    DECLARE EXIT HANDLER FOR 1452
	BEGIN
		SET msg = 'Chave(s) estrangeira(s) não encontrada(s)!';
        SELECT msg;
	END;
    call calcular_total_diarias(inicio, fim, preco_diaria, total);
    
    SET repeticoes = (SELECT COUNT(*) FROM clientes WHERE nome = cliente_nome);
    IF repeticoes = 1 THEN
		SET id = (SELECT cliente_id FROM clientes WHERE nome = cliente_nome);
        -- SET reserva_id = (SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR) FROM reservas);
        CALL next_reserva_id(reserva_id);
		INSERT INTO reservas VALUES (
			reserva_id, id, hospedagem_id, inicio, fim, total
		);
		SET msg = 'Reserva cadastrada com sucesso!';
		SELECT msg;
	ELSEIF repeticoes = 0 THEN
		SET msg = 'ERRO: NOME NÃO CADASTRADO COMO CLIENTE';
        SELECT msg;
	ELSE
		SET msg = 'ERRO: NOME COM VÁRIOS CADASTROS DE CLIENTE';
        SELECT msg;
	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reservas_procedures` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`localhost` PROCEDURE `reservas_procedures`(
	reserva_id VARCHAR(20),
    cliente_id VARCHAR(20),
    hospedagem_id VARCHAR(20),
    inicio DATE,
    fim DATE,
    preco DECIMAL(10, 2)
)
BEGIN
	INSERT INTO reservas(reserva_id, cliente_id, hospedagem_id, data_inicio, data_fim, preco_total) 
    VALUES (reserva_id, cliente_id, hospedagem_id, inicio, fim, preco);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 14:01:19
