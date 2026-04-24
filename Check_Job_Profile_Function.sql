DELIMITER $$

CREATE OR REPLACE FUNCTION check_job_profile(exp INT, role varchar(24))
RETURNS VARCHAR(24)
DETERMINISTIC
BEGIN
    DECLARE role_status VARCHAR(24);

    IF exp <= 2 and role = 'JUNIOR DATA SCIENTIST'  THEN
        set role_status = 'OK';
    ELSEIF exp > 2 AND exp <= 5 and role = 'ASSOCIATE DATA SCIENTIST' THEN
        SET role_status = 'OK';
    ELSEIF exp > 5 AND exp <= 10  and role = 'SENIOR DATA SCIENTIST' THEN
        SET role_status = 'OK';
    ELSEIF exp > 10 AND exp <= 12  and role = 'LEAD DATA SCIENTIST' THEN
        SET role_status = 'OK';
    ELSEIF exp > 12 AND exp <= 16  and role = 'MANAGER' THEN
        SET role_status = 'OK';
    ELSE
        SET role_status = 'NOT OK';
    END IF;

    RETURN role_status;
END$$

DELIMITER ;