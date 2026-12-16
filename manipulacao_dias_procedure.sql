USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`manipulacao_dias_procedure`;

DELIMITER $$
USE `Insight_Places`$$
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
END$$

DELIMITER ;