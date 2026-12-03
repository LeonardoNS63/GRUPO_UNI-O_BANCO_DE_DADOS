DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_calcular_media`(p_id_matricula INT) RETURNS decimal(4,2)
    READS SQL DATA
BEGIN 
    DECLARE v_media DECIMAL(4,2); 
    SELECT ROUND( 
        (COALESCE(historia, 0) + COALESCE(geografia, 0) +  
         COALESCE(matematica, 0) + COALESCE(ciencia, 0)) / 4, 
        2 
    ) 
    INTO v_media 
    FROM notas 
    WHERE id_matricula = p_id_matricula; 
 
    RETURN COALESCE(v_media, 0.00); 
END$$
DELIMITER ;



DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_realizar_matricula`( 
    IN p_id_aluno INT, 
    IN p_id_turma INT 
)
BEGIN 
    DECLARE v_status VARCHAR(20); 
 
    SELECT status INTO v_status 
    FROM aluno 
    WHERE id_aluno = p_id_aluno; 
 
    IF v_status IS NULL THEN 
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Operação bloqueada: Aluno não encontrado no sistema.'; 
    ELSEIF v_status <> 'Ativo' THEN 
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Operação bloqueada: Apenas alunos com status Ativo podem ser matriculados.'; 
    ELSE 
        INSERT INTO matricula (id_aluno, id_turma, data_matricula) 
        VALUES (p_id_aluno, p_id_turma, CURRENT_DATE()); 
    END IF; 
END$$
DELIMITER ;



CREATE TRIGGER `trg_criar_boletim_apos_matricula` AFTER INSERT ON `matricula`
 FOR EACH ROW BEGIN 
INSERT INTO notas (id_matricula) 
VALUES (NEW.id_matricula); 
END