-- Crée la procédure stockée ComputeAverageScoreForUser qui calcule et enregistre la moyenne d'un élève
DROP PROCEDURE IF EXISTS ComputeAverageScoreForUser;
DELIMITER $$
-- ComputeAverageScoreForUser(user_id) : calcule la moyenne des scores puis la range dans users.average_score
CREATE PROCEDURE ComputeAverageScoreForUser(IN user_id INT)
BEGIN
    DECLARE moyenne FLOAT;
    SELECT AVG(score) INTO moyenne FROM corrections WHERE corrections.user_id = user_id;
    UPDATE users SET average_score = moyenne WHERE id = user_id;
END$$
DELIMITER ;
