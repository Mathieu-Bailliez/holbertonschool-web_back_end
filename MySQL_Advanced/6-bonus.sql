-- Crée la procédure stockée AddBonus qui ajoute une nouvelle correction pour un élève
DROP PROCEDURE IF EXISTS AddBonus;
DELIMITER $$
-- AddBonus(user_id, project_name, score) : crée le projet s'il n'existe pas, puis ajoute la correction
CREATE PROCEDURE AddBonus(IN user_id INT, IN project_name VARCHAR(255), IN score INT)
BEGIN
    DECLARE id_du_projet INT;
    IF NOT EXISTS (SELECT 1 FROM projects WHERE name = project_name) THEN
        INSERT INTO projects (name) VALUES (project_name);
    END IF;
    SELECT id INTO id_du_projet FROM projects WHERE name = project_name LIMIT 1;
    INSERT INTO corrections (user_id, project_id, score)
    VALUES (user_id, id_du_projet, score);
END$$
DELIMITER ;
