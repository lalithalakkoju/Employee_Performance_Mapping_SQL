DELIMITER //

CREATE PROCEDURE employees_exp_morethan_3()
BEGIN
    SELECT 
        EMP_ID, 
        CONCAT(FIRST_NAME, ' ', LAST_NAME) AS EMP_NAME, 
        EXP AS EXPERIENCE 
    FROM 
        emp_record_table 
    WHERE 
        EXP > 3;
END //

DELIMITER ;