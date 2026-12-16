USE `Insight_Places`;
DROP procedure IF EXISTS `Insight_Places`.`manipulacao_datas_procedure`;

DELIMITER $$
USE `Insight_Places`$$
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
END$$

DELIMITER ;