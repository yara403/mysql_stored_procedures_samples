USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`lista_procedures`;

DELIMITER $$
USE `Insight_Places`$$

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
END$$

DELIMITER ;