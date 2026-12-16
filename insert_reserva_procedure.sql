USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`insert_reserva_procedure`;

DELIMITER $$
USE `Insight_Places`$$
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
END$$

DELIMITER ;