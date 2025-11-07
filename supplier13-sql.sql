

CREATE TABLE Supplier (
    Sid INT PRIMARY KEY,
    Sname VARCHAR(50),
    address VARCHAR(100)
);


CREATE TABLE Parts (
    Pid INT PRIMARY KEY,
    Pname VARCHAR(50),
    Color VARCHAR(20)
);


CREATE TABLE Catalog (
    Sid INT,
    Pid INT,
    cost DECIMAL(10,2),
    FOREIGN KEY (Sid) REFERENCES Supplier(Sid),
    FOREIGN KEY (Pid) REFERENCES Parts(Pid)
);


INSERT INTO Supplier VALUES
    (1, 'Aryan', 'Pune'),
    (2, 'Shubham', 'Mumbai'),
    (3, 'Suyog', 'Delhi');



INSERT INTO Parts VALUES
    (101, 'Bolt', 'Green'),
    (102, 'Nut', 'Red'),
    (103, 'Screw', 'Blue'),
    (104, 'Washer', 'Green');


INSERT INTO Catalog VALUES
    (1, 101, 20),
    (2, 102, 30),
    (3, 103, 25),
    (1, 104, 40);


SELECT Pname
FROM Parts
WHERE Color = 'Green';



SELECT DISTINCT S.Sname
FROM Supplier S
JOIN Catalog C ON S.Sid = C.Sid
JOIN Parts P ON C.Pid = P.Pid
WHERE P.Color = 'Red';


SELECT DISTINCT P.Pname
FROM Parts P
JOIN Catalog C ON P.Pid = C.Pid
WHERE C.cost > 25;



CREATE TABLE Person (
    pname VARCHAR(50) PRIMARY KEY,
    street VARCHAR(100),
    city VARCHAR(50),
    salary DECIMAL(10,2)
    );



CREATE TABLE Company (
    cname VARCHAR(50) PRIMARY KEY,
    city VARCHAR(50)
);


CREATE TABLE Manages (
    pname VARCHAR(50),
    mname VARCHAR(50),
    FOREIGN KEY (pname) REFERENCES Person(pname)
);



INSERT INTO Person VALUES
    ('Ravi', 'FC Road', 'Pune', 4000),
    ('Meena', 'JM Road', 'Pune', 2800),
    ('Sonal', 'MG Road', 'Mumbai', 3500);



INSERT INTO Company VALUES
    ('Idea', 'Pune'),
    ('Jio', 'Mumbai');



INSERT INTO Manages VALUES
    ('Ravi', 'Idea'),
    ('Sonal', 'Jio');




SELECT P.street, P.city
FROM Person P
JOIN Manages M ON P.pname = M.pname
WHERE M.mname = 'Idea'
  AND P.city = 'Pune'
  AND P.salary > 3000;


CREATE TABLE Student (
    Rollno INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100)
);



CREATE TABLE Subject (
    sub_code INT PRIMARY KEY,
    sub_name VARCHAR(50)
);



CREATE TABLE Marks (
    Rollno INT,
    sub_code INT,
    marks INT,
    FOREIGN KEY (Rollno) REFERENCES Student(Rollno),
    FOREIGN KEY (sub_code) REFERENCES Subject(sub_code)
);



INSERT INTO Student VALUES
    (1, 'Rohit', 'Pune'),
    (2, 'Sonal', 'Mumbai'),
    (3, 'Meena', 'Delhi');


INSERT INTO Subject VALUES
    (101, 'DBMS'),
    (102, 'CNS'),
    (103, 'OS');



INSERT INTO Marks VALUES
    (1, 101, 78),
    (1, 102, 60),
    (2, 101, 35),
    (2, 102, 45),
    (3, 101, 28);



SELECT S.name, AVG(M.marks) AS Average_Marks
FROM Student S
JOIN Marks M ON S.Rollno = M.Rollno
GROUP BY S.name;



SELECT COUNT(*) AS Failed_Students
FROM Marks M
JOIN Subject S ON M.sub_code = S.sub_code
WHERE S.sub_name = 'DBMS' AND M.marks < 40;


