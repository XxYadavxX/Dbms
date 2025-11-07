

CREATE TABLE Library (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100),
    author VARCHAR(100),
    price DECIMAL(8,2)
);



INSERT INTO Library (book_name, author, price) VALUES
    ('Python Basics', 'John Doe', 450.00),
    ('SQL Mastery', 'Jane Smith', 550.00),
    ('AI Fundamentals', 'Tom Clark', 700.00);




CREATE TABLE Library_Audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    book_name VARCHAR(100),
    author VARCHAR(100),
    price DECIMAL(8,2),
    action_type VARCHAR(20),
    action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);




DELIMITER $$
CREATE TRIGGER trg_Library_Update
BEFORE UPDATE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit (book_id, book_name, author, price, action_type)
    VALUES (OLD.book_id, OLD.book_name, OLD.author, OLD.price, 'UPDATED');
END$$


DELIMITER ;



DELIMITER $$
CREATE TRIGGER trg_Library_Delete
BEFORE DELETE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit (book_id, book_name, author, price, action_type)
    VALUES (OLD.book_id, OLD.book_name, OLD.author, OLD.price, 'DELETED');
END$$


DELIMITER ;



UPDATE Library
SET price = 600.00
WHERE book_id = 2;


DELETE FROM Library
WHERE book_id = 1;


SELECT * FROM Library;


SELECT * FROM Library_Audit;




