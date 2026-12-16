CALL hello_world;
call listar_clientes;
CALL listar_hospedagens_apt;
DROP PROCEDURE listar_hospedagens_apt;

show databases;
use Insight_Places;
call data_hora;

SELECT * FROM clientes limit 10;
SELECT * FROM hospedagens limit 10;
SELECT * FROM reservas limit 10;

call reservas_procedures('0707', '1000', '100', '2026-07-01', '2026-07-07', 1050.00);
call insert_reserva_procedure('0701', '1000', '100', '2026-01-01', '2026-01-07', 150.00);
call insert_reserva_procedure('0702', '10005', '100', '2026-01-01', '2026-01-07', 150.00);
SELECT * FROM reservas WHERE cliente_id = '1000';
SELECT * FROM reservas WHERE reserva_id = '0702';

select nome from clientes group by nome having count(nome) = 5;
select * from clientes where nome = 'Luana Moura';
SELECT COUNT(*) FROM clientes WHERE nome = 'Luana Moura';
call insert_com_if_procedure('0612', 'Luana Moura', '100', '2026-06-11', '2026-06-13', 250.00);
select * from clientes where nome = 'Maria Cardoso';
call insert_com_if_procedure('0501', 'Maria Cardoso', '100', '2026-05-01', '2026-05-03', 250.00);
select * from clientes where nome = 'Maria Moura';
call insert_com_if_procedure('0501.2', 'Maria Moura', '100', '2026-05-01', '2026-05-03', 250.00);
SELECT * FROM reservas where reserva_id in ('0501', '0501.2', '0612');

call insert_com_case_procedure('0501', 'Maria Cardoso', '100', '2026-05-01', '2026-05-03', 250.00);
call insert_com_case_procedure('0501.2', 'Maria Moura', '100', '2026-05-01', '2026-05-03', 250.00);
SELECT * FROM reservas where reserva_id in ('0501', '0501.2', '0612');

call insert_com_case_procedure2('0501', 'Maria Cardoso', '100', '2026-05-01', '2026-05-03', 250.00);
call insert_com_case_procedure2('0501.2', 'Maria Moura', '100', '2026-05-01', '2026-05-03', 250.00);
SELECT * FROM reservas where reserva_id in ('0501', '0501.2', '0612');
select nome from clientes group by nome having count(nome) = 1;
call insert_com_case_procedure2('0501', 'Srta. Clara Jesus', '100', '2026-05-01', '2026-05-03', 300.00);
SELECT * FROM reservas where reserva_id in ('0501', '0501.2', '0612');

SELECT '2026-05-01' + INTERVAL 10 DAY;
call manipulacao_datas_procedure('0501.2', 'Maria Moura', '100', '2026-05-01', 10, 250.00);
call manipulacao_datas_procedure('0501.2', 'Maria Cardoso', '100', '2026-05-01', 5, 200.00);
call manipulacao_datas_procedure('0612.2', 'Paulo Vieira', '100', '2026-06-10', 3, 500.00);
SELECT * FROM reservas where reserva_id in ('0501', '0501.2', '0612', '0612.2', '1205.2');

DELETE FROM reservas where reserva_id = '0501.2';
select dayofweek((SELECT '2026-06-10' + INTERVAL 1 DAY));
call manipulacao_dias_procedure('0501.2', 'Paulo Vieira', '100', '2026-06-10', 10, 250.00);
call manipulacao_dias_procedure('1205.2', 'Paulo Vieira', '100', '2026-12-05', 7, 200.00);
SELECT * FROM reservas where cliente_id = '1003';

call procedure_com_subprocedure('0501.3', 'Theo Lopes', '100', '2026-05-01', '2026-05-03', 500.00);
SELECT * FROM reservas where cliente_id = '1040';
SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR) FROM reservas;
call procedure_com_subprocedure('Theo Lopes', '100', '2026-06-10', '2026-06-13', 600.00);
DELETE FROM reservas where reserva_id = '0612.2';
DELETE FROM reservas where reserva_id = '1205.2';
DELETE FROM reservas where reserva_id = '0501.3';
call procedure_com_subprocedure('Theo Lopes', '100', '2026-04-29', '2026-05-03', 500.00);

DROP TEMPORARY TABLE IF EXISTS lista_nomes;
CREATE TEMPORARY TABLE lista_nomes(nome VARCHAR(100));
CALL lista_procedures('Luana Moura,Enrico Correia,Paulo Vieira,Marina Nunes');
SELECT * FROM lista_nomes;

DROP TEMPORARY TABLE IF EXISTS lista_nomes;
CREATE TEMPORARY TABLE lista_nomes(nome VARCHAR(100));
CALL lista_procedures('João,Pedro,Maria,Lucia,Joana,Beatriz');
SELECT * FROM lista_nomes;
CALL cursor_procedure();