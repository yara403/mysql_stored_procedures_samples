USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`procedure_com_subprocedure`;

DELIMITER $$
USE `Insight_Places`$$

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
END$$

DELIMITER ;