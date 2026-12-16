USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`calcular_total_diarias`;

DELIMITER $$
USE `Insight_Places`$$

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
END$$

DELIMITER ;