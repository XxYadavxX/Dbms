

CREATE TABLE areas (
    radius INT PRIMARY KEY,
    area DECIMAL(10,2)
);

DELIMITER $$
CREATE PROCEDURE populate_areas()
BEGIN
    DECLARE v INT DEFAULT 1;
    DECLARE v_area DOUBLE;


    TRUNCATE TABLE areas;

    WHILE v <= 10 DO
        SET v_area = PI() * v * v;
        INSERT INTO areas (radius, area)
          VALUES (v, ROUND(v_area, 2));
        SET v = v + 1;
    END WHILE;
END$$


DELIMITER ;
CALL populate_areas();


SELECT * FROM areas ORDER BY radius;





CREATE TABLE areas (
    radius INT PRIMARY KEY,
    area DECIMAL(10,2)
);

DELIMITER $$
CREATE PROCEDURE populate_areas()
BEGIN
    DECLARE v INT DEFAULT 5;
    DECLARE v_area DOUBLE;
    TRUNCATE TABLE areas;
    WHILE v <= 9 DO
        SET v_area = PI() * v * v;
        INSERT INTO areas (radius, area)
        VALUES (v, ROUND(v_area, 2));
        SET v = v + 1;
    END WHILE;
END$$


DELIMITER ;
CALL populate_areas();


SELECT * FROM areas ORDER BY radius;




