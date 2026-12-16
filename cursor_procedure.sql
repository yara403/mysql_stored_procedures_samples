USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`cursor_procedure`;

DELIMITER $$
USE `Insight_Places`$$

CREATE DEFINER=`admin`@`localhost` PROCEDURE `cursor_procedure`()
BEGIN
	DECLARE fim_iterator INTEGER DEFAULT 0;
    DECLARE nome_tmp VARCHAR(100);
    DECLARE email VARCHAR(100);
    -- DECLARE iterator CURSOR FOR SELECT nome FROM lista_nomes;
    DECLARE iterator CURSOR FOR SELECT nome, contato FROM clientes LIMIT 5;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fim_iterator = 1;
    
	OPEN iterator;
    -- FETCH iterator INTO nome_tmp;
    FETCH iterator INTO nome_tmp, email;
    WHILE fim_iterator = 0 DO
		-- SELECT nome_tmp;
        SELECT nome_tmp, email;
        -- FETCH iterator INTO nome_tmp;
		FETCH iterator INTO nome_tmp, email;
    END WHILE;
    CLOSE iterator;
    
END$$

DELIMITER ;