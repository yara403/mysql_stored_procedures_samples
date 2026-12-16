USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`next_reserva_id`;

DELIMITER $$
USE `Insight_Places`$$

CREATE DEFINER=`admin`@`localhost` PROCEDURE `next_reserva_id`(INOUT next_id VARCHAR(100))
BEGIN
	SET next_id = (SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR) FROM reservas);
    SELECT next_id;
END$$

DELIMITER ;