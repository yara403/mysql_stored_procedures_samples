USE `Insight_Places`;
DROP procedure IF EXISTS `reservas_procedures`;

USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`reservas_procedures`;

DELIMITER $$
USE `Insight_Places`$$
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
END$$

DELIMITER ;