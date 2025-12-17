CREATE DATABASE 94_b_todor;
USE 94_b_todor;
CREATE TABLE students(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
egn VARCHAR(10) NOT NULL UNIQUE,
address VARCHAR(50) NOT NULL,
phone VARCHAR(10) NULL DEFAULT NULL,
class VARCHAR(2) NULL DEFAULT NULL
);
CREATE TABLE sports(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL
);
CREATE TABLE coaches(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
egn VARCHAR(10) NOT NULL UNIQUE
);
CREATE TABLE sportGroup(
id INT AUTO_INCREMENT PRIMARY KEY,
location VARCHAR(50) NOT NULL,
dayOfWeek ENUM('Mon','Tur','Wed','Thur','Fri','Sat','Sun'),
hourOfTraining TIME NOT NULL,
UNIQUE KEY(location,dayOfWeek,hourOfTraining),
sport_id INT NOT NULL,
CONSTRAINT FOREIGN KEY(sport_id) REFERENCES sports(id),
coaches_id INT NOT NULL,
CONSTRAINT FOREIGN KEY(coaches_id) REFERENCES coaches(id)
);
CREATE TABLE student_sportGroup(
student_id INT NOT NULL,
CONSTRAINT FOREIGN KEY (student_id) REFERENCES students(id),
sportGroup_id INT NOT NULL,
CONSTRAINT FOREIGN KEY (sportGroup_id) REFERENCES sportGroup(id),
PRIMARY KEY (student_id,sportGroup_id)
);
INSERT INTO sports
VALUES
(NULL, 'football'),
(NULL,'volleyball'),
(NULL, 'tennis');
INSERT INTO coaches(name,egn)
VALUES
('Ivan Petrov', '8701023456'),
('Ilian Todorov', '8802024567'),
('Gosho', '9802047890'),
('Todor Teodorov', '0009121235'); 
UPDATE coaches
SET name='Georgi Ivajlov'
WHERE id=3;
DELETE FROM coaches
WHERE id=2;
SELECT *
FROM coaches;
SELECT name,egn
FROM coaches;
SELECT name,id
FROM coaches
WHERE id>=2 and id<=4;
INSERT INTO coaches(name,egn)
VALUES
('Ana', '0203047890'),
('Valya', '0502056789');
SELECT id,name,egn
from coaches
WHERE id BETWEEN 3 AND 5;
INSERT INTO coaches(name,egn)
VALUES
('Aneta', '0606060606');
SELECT id,name
FROM coaches
WHERE name LIKE '%n%';
INSERT INTO students(name,egn,address,phone,class)
VALUES
('Iliayan Ivanov','9401150045','Sofia-Mladost1','0895345123','10'),
('Ivan Iliev','9510104512','Sofia-Lulin','0896786453','11'),
('Elena Petrova','9505052154','Sofia-Mladost2','0899123456','11'),
('Ivan Iliev','9510104542','Sofia-Mladost3','0897123456','11'),
('Maria Dimova','9510104547','Sofia-Mladost4','088898654','11'),
('Antoaneta Ivanova','9411104547','Sofia-Krasno selo','0877123456','10');
INSERT INTO sportgroup(location,dayOfWeek,hourOfTraining,sport_id,coaches_id)
Values
('Sofia-Mladost1','Mon','08:00:00',1,1),
('Sofia-Mladost1','Mon','09:00:00',1,3),
('Sofia-Lulin','Sun','08:00:00',2,1),
('Sofia-Lulin','Sun','09:00:00',2,3),
('Plovdiv','Mon','12:00:00',1,1);
INSERT INTO student_sportgroup(student_id,sportGroup_id)
Values
('1','31'),
('2','31'),
('3','31'),
('4','32'),
('5','32'),
('1','33'),
('2','33'),
('3','33');
SELECT sportGroup.location,
sportgroup.dayOfWeek,
sportgroup.hourOfTraining,
sports.name
FROM sportGroup inner join sports
ON sportgroup.sport_id=sports.id;

SELECT distinct coaches.name,sports.name
FROM coaches JOIN sportgroup
on coaches_id=sportgroup.coaches_id
join sports
on sportgroup.sport_id=sports.id;

SELECT coaches.name,sports.name
FROM coaches JOIN sports
on coaches.id IN(
SELECT coaches_id
from sportgroup
where sportgroup.sport_id=sports.id);

select sports.name, coaches.name
from coaches join sports
on coaches.id in (
	select coaches_id from sportgroup
    where sportgroup.sport_id = sports.id);
    
INSERT INTO sportgroup(location,dayOfWeek,hourOfTraining,sport_id,coaches_id)
VALUES ('Sofia-Darvenitza','Sat','08:00:00',1,NULL);

select sportgroup.location, sportgroup.dayOfWeek,
coaches.name
from sportgroup join coaches
on sportgroup.coaches_id = coaches.id;

(select sportgroup.location, coaches.name
 from sportGroup right join coaches on sportGroup.coaches_id = coaches.id);

SELECT DISTINCT coaches.name as CoachName, sportgroup.location as Sgroup, sportGroup.sport_id as sportID
FROM coaches JOIN sportGroup, sports
WHERE sportGroup.location = 'Sofia-Mladost1' || 'Plovdiv';


CREATE TABLE programmers(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    name VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL ,
    startWorkingDate DATE,
    teamLead_id INT NULL DEFAULT NULL,
    CONSTRAINT FOREIGN KEY (teamLead_id) REFERENCES programmers(id)
);

INSERT INTO programmers (name, address, startWorkingDate, teamLead_id) VALUES
    ('Ivan', 'Sofia', '1999-05-25', NULL),
    ('Pesho', 'Dobrich', '2006-05-25', 1),
    ('Misho', 'Varna', '1999-06-25', 2),
    ('Gosho', 'Sofia', '1999-05-25', NULL),
    ('Yasen', 'Burgas', '2023-05-01', 3);

SELECT progr.name as ProgrammerName, progr.address as ProgrammerAddress,
       teamLeads.name as TeamLeadName
FROM programmers as progr JOIN programmers as teamLeads
WHERE progr.teamLead_id = teamLeads.id;

SELECT DISTINCT teamLeads.id, teamLeads.name as TeamLeadName, teamLeads.address as TeamLeadAddr
FROM programmers as teamLeads
Join programmers as progr ON progr.teamLead_id = teamLeads.id;

SELECT
    s1.name AS Student1,
    s2.name AS Student2,
    sp.name AS Sport
FROM
    student_sportGroup sg1
        JOIN
    students s1 ON sg1.student_id = s1.id
        JOIN
    student_sportGroup sg2 ON sg1.sportGroup_id = sg2.sportGroup_id AND sg1.student_id < sg2.student_id
        JOIN
    students s2 ON sg2.student_id = s2.id
        JOIN
    sportGroup g ON sg1.sportGroup_id = g.id
        JOIN
    sports sp ON g.sport_id = sp.id;

INSERT INTO student_sportGroup (student_id, sportGroup_id)
VALUES
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 2);

SELECT COUNT(coaches_id) as CountOfSportGroupWithCoaches
FROM sportGroup;

CREATE TABLE taxesPayment(
    id int auto_increment primary key,
    student_id int not null ,
    group_id int not null,
    constraint foreign key (student_id) references  students(id),
    constraint foreign key (group_id) references sportGroup(id),
    paymentAmount double not null ,
    month int,
    year year,
    dateOfPayment datetime
);
INSERT INTO taxesPayment(student_id,group_id,paymentAmount,month,year,dateOfPayment)
VALUES
    (1,1,100,3,2024,now()),
    (1,1,200,4,2024,now()),
    (1,1,300,5,2024,now());

SELECT * from taxesPayment;

SELECT  SUM(paymentAmount) as SumOfPayments
FROM taxesPayment
WHERE student_id = 4;
SELECT  MIN(paymentAmount) as MinOfPayments
FROM taxesPayment
WHERE student_id = 4;
SELECT  MAX(paymentAmount) as MaxOfPayments
FROM taxesPayment
WHERE student_id = 4;
SELECT  AVG(paymentAmount) as AvgOfPayments
FROM taxesPayment
WHERE student_id = 4;

SELECT group_id ,AVG(paymentAmount) as AvgOfPayments
FROM taxesPayment
GROUP BY group_id;

SELECT students.id, students.name as StudName,SUM(tp.paymentAmount) as SumOfAllPaymentPerMonth, tp.month as Month
FROM taxesPayment as tp join students on tp.student_id = students.id
group by month, student_id
HAVING SumOfAllPaymentPerMonth > 100;

CREATE VIEW StudentTrainingSchedule AS
SELECT
    students.name AS StudentName,
    sportGroup.location AS GroupLocation,
    sportGroup.dayOfWeek AS TrainingDay,
    coaches.name AS CoachName,
    sports.name AS SportName
FROM students
         JOIN student_sportGroup ON students.id = student_sportGroup.student_id
         JOIN sportGroup ON student_sportGroup.sportGroup_id = sportGroup.id
         JOIN coaches ON sportGroup.coaches_id = coaches.id
         JOIN sports ON sportGroup.sport_id = sports.id;


SELECT * FROM StudentTrainingSchedule;

ALTER TABLE sportGroup
DROP FOREIGN KEY sportgroup_ibfk_2;
ALTER TABLE sportGroup
ADD CONSTRAINT FOREIGN KEY coaches_id_key (coaches_id)
REFERENCES coaches(id)
ON DELETE SET NULL ON UPDATE CASCADE;
DELETE from coaches
where id = 2;

UPDATE student_sportGroup
SET sportGroup_id = (
    SELECT sg.id
    FROM sportGroup sg
             JOIN sports s ON sg.sport_id = s.id
    WHERE sg.sport_id = (
        SELECT sport_id
        FROM sportGroup
        WHERE id = 2
    )
      AND sg.id != 2
    LIMIT 1
)
WHERE sportGroup_id = 2;

UCREATE DATABASE 94_b_todor;
USE 94_b_todor;
CREATE TABLE students(
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         name VARCHAR(50) NOT NULL,
                         egn VARCHAR(10) NOT NULL UNIQUE,
                         address VARCHAR(50) NOT NULL,
                         phone VARCHAR(10) NULL DEFAULT NULL,
                         class VARCHAR(2) NULL DEFAULT NULL
);
CREATE TABLE sports(
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       name VARCHAR(50) NOT NULL
);
CREATE TABLE coaches(
                        id INT AUTO_INCREMENT PRIMARY KEY,
                        name VARCHAR(50) NOT NULL,
                        egn VARCHAR(10) NOT NULL UNIQUE
);
CREATE TABLE sportGroup(
                           id INT AUTO_INCREMENT PRIMARY KEY,
                           location VARCHAR(50) NOT NULL,
                           dayOfWeek ENUM('Mon','Tur','Wed','Thur','Fri','Sat','Sun'),
                           hourOfTraining TIME NOT NULL,
                           UNIQUE KEY(location,dayOfWeek,hourOfTraining),
                           sport_id INT NOT NULL,
                           CONSTRAINT FOREIGN KEY(sport_id) REFERENCES sports(id),
                           coaches_id INT NOT NULL,
                           CONSTRAINT FOREIGN KEY(coaches_id) REFERENCES coaches(id)
);
CREATE TABLE student_sportGroup(
                                   student_id INT NOT NULL,
                                   CONSTRAINT FOREIGN KEY (student_id) REFERENCES students(id),
                                   sportGroup_id INT NOT NULL,
                                   CONSTRAINT FOREIGN KEY (sportGroup_id) REFERENCES sportGroup(id),
                                   PRIMARY KEY (student_id,sportGroup_id)
);
INSERT INTO sports
VALUES
    (NULL, 'football'),
    (NULL,'volleyball'),
    (NULL, 'tennis');
INSERT INTO coaches(name,egn)
VALUES
    ('Ivan Petrov', '8701023456'),
    ('Ilian Todorov', '8802024567'),
    ('Gosho', '9802047890'),
    ('Todor Teodorov', '0009121235');
UPDATE coaches
SET name='Georgi Ivajlov'
WHERE id=3;
DELETE FROM coaches
WHERE id=2;
SELECT *
FROM coaches;
SELECT name,egn
FROM coaches;
SELECT name,id
FROM coaches
WHERE id>=2 and id<=4;
INSERT INTO coaches(name,egn)
VALUES
    ('Ana', '0203047890'),
    ('Valya', '0502056789');
SELECT id,name,egn
from coaches
WHERE id BETWEEN 3 AND 5;
INSERT INTO coaches(name,egn)
VALUES
    ('Aneta', '0606060606');
SELECT id,name
FROM coaches
WHERE name LIKE '%n%';
INSERT INTO students(name,egn,address,phone,class)
VALUES
    ('Iliayan Ivanov','9401150045','Sofia-Mladost1','0895345123','10'),
    ('Ivan Iliev','9510104512','Sofia-Lulin','0896786453','11'),
    ('Elena Petrova','9505052154','Sofia-Mladost2','0899123456','11'),
    ('Ivan Iliev','9510104542','Sofia-Mladost3','0897123456','11'),
    ('Maria Dimova','9510104547','Sofia-Mladost4','088898654','11'),
    ('Antoaneta Ivanova','9411104547','Sofia-Krasno selo','0877123456','10');
INSERT INTO sportgroup(location,dayOfWeek,hourOfTraining,sport_id,coaches_id)
Values
    ('Sofia-Mladost1','Mon','08:00:00',1,1),
    ('Sofia-Mladost1','Mon','09:00:00',1,3),
    ('Sofia-Lulin','Sun','08:00:00',2,1),
    ('Sofia-Lulin','Sun','09:00:00',2,3),
    ('Plovdiv','Mon','12:00:00',1,1);
INSERT INTO student_sportgroup(student_id,sportGroup_id)
Values
    ('1','31'),
    ('2','31'),
    ('3','31'),
    ('4','32'),
    ('5','32'),
    ('1','33'),
    ('2','33'),
    ('3','33');
SELECT sportGroup.location,
       sportgroup.dayOfWeek,
       sportgroup.hourOfTraining,
       sports.name
FROM sportGroup inner join sports
                           ON sportgroup.sport_id=sports.id;

SELECT distinct coaches.name,sports.name
FROM coaches JOIN sportgroup
                  on coaches_id=sportgroup.coaches_id
             join sports
                  on sportgroup.sport_id=sports.id;

SELECT coaches.name,sports.name
FROM coaches JOIN sports
                  on coaches.id IN(
                      SELECT coaches_id
                      from sportgroup
                      where sportgroup.sport_id=sports.id);

select sports.name, coaches.name
from coaches join sports
                  on coaches.id in (
                      select coaches_id from sportgroup
                      where sportgroup.sport_id = sports.id);

INSERT INTO sportgroup(location,dayOfWeek,hourOfTraining,sport_id,coaches_id)
VALUES ('Sofia-Darvenitza','Sat','08:00:00',1,NULL);

select sportgroup.location, sportgroup.dayOfWeek,
       coaches.name
from sportgroup join coaches
                     on sportgroup.coaches_id = coaches.id;

(select sportgroup.location, coaches.name
 from sportGroup right join coaches on sportGroup.coaches_id = coaches.id);

SELECT DISTINCT coaches.name as CoachName, sportgroup.location as Sgroup, sportGroup.sport_id as sportID
FROM coaches JOIN sportGroup, sports
WHERE sportGroup.location = 'Sofia-Mladost1' || 'Plovdiv';


CREATE TABLE programmers(
                            id INT AUTO_INCREMENT PRIMARY KEY ,
                            name VARCHAR(255) NOT NULL,
                            address VARCHAR(255) NOT NULL ,
                            startWorkingDate DATE,
                            teamLead_id INT NULL DEFAULT NULL,
                            CONSTRAINT FOREIGN KEY (teamLead_id) REFERENCES programmers(id)
);

INSERT INTO programmers (name, address, startWorkingDate, teamLead_id) VALUES
                                                                           ('Ivan', 'Sofia', '1999-05-25', NULL),
                                                                           ('Pesho', 'Dobrich', '2006-05-25', 1),
                                                                           ('Misho', 'Varna', '1999-06-25', 2),
                                                                           ('Gosho', 'Sofia', '1999-05-25', NULL),
                                                                           ('Yasen', 'Burgas', '2023-05-01', 3);

SELECT progr.name as ProgrammerName, progr.address as ProgrammerAddress,
       teamLeads.name as TeamLeadName
FROM programmers as progr JOIN programmers as teamLeads
WHERE progr.teamLead_id = teamLeads.id;

SELECT DISTINCT teamLeads.id, teamLeads.name as TeamLeadName, teamLeads.address as TeamLeadAddr
FROM programmers as teamLeads
         Join programmers as progr ON progr.teamLead_id = teamLeads.id;

SELECT
    s1.name AS Student1,
    s2.name AS Student2,
    sp.name AS Sport
FROM
    student_sportGroup sg1
        JOIN
    students s1 ON sg1.student_id = s1.id
        JOIN
    student_sportGroup sg2 ON sg1.sportGroup_id = sg2.sportGroup_id AND sg1.student_id < sg2.student_id
        JOIN
    students s2 ON sg2.student_id = s2.id
        JOIN
    sportGroup g ON sg1.sportGroup_id = g.id
        JOIN
    sports sp ON g.sport_id = sp.id;

INSERT INTO student_sportGroup (student_id, sportGroup_id)
VALUES
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 2);

SELECT COUNT(coaches_id) as CountOfSportGroupWithCoaches
FROM sportGroup;

CREATE TABLE taxesPayment(
                             id int auto_increment primary key,
                             student_id int not null ,
                             group_id int not null,
                             constraint foreign key (student_id) references  students(id),
                             constraint foreign key (group_id) references sportGroup(id),
                             paymentAmount double not null ,
                             month int,
                             year year,
                             dateOfPayment datetime
);
INSERT INTO taxesPayment(student_id,group_id,paymentAmount,month,year,dateOfPayment)
VALUES
    (1,4,500,4,2015,now()),
    (2,3,400,5,2026,now()),
    (3,3,200,9,2021,now()),
    (4,1,100,7,2024,now());

SELECT * from taxesPayment;

SELECT  SUM(paymentAmount) as SumOfPayments
FROM taxesPayment
WHERE student_id = 4;
SELECT  MIN(paymentAmount) as MinOfPayments
FROM taxesPayment
WHERE student_id = 4;
SELECT  MAX(paymentAmount) as MaxOfPayments
FROM taxesPayment
WHERE student_id = 4;
SELECT  AVG(paymentAmount) as AvgOfPayments
FROM taxesPayment
WHERE student_id = 4;

SELECT group_id ,AVG(paymentAmount) as AvgOfPayments
FROM taxesPayment
GROUP BY group_id;

SELECT students.id, students.name as StudName,SUM(tp.paymentAmount) as SumOfAllPaymentPerMonth, tp.month as Month
FROM taxesPayment as tp join students on tp.student_id = students.id
group by month, student_id
HAVING SumOfAllPaymentPerMonth > 100;

CREATE VIEW StudentTrainingSchedule AS
SELECT
    students.name AS StudentName,
    sportGroup.location AS GroupLocation,
    sportGroup.dayOfWeek AS TrainingDay,
    coaches.name AS CoachName,
    sports.name AS SportName
FROM students
         JOIN student_sportGroup ON students.id = student_sportGroup.student_id
         JOIN sportGroup ON student_sportGroup.sportGroup_id = sportGroup.id
         JOIN coaches ON sportGroup.coaches_id = coaches.id
         JOIN sports ON sportGroup.sport_id = sports.id;


SELECT * FROM StudentTrainingSchedule;

ALTER TABLE sportGroup
    DROP FOREIGN KEY sportgroup_ibfk_2;
ALTER TABLE sportGroup
    ADD CONSTRAINT FOREIGN KEY coaches_id_key (coaches_id)
        REFERENCES coaches(id)
        ON DELETE SET NULL ON UPDATE CASCADE;
DELETE from coaches
where id = 2;

UPDATE student_sportGroup
SET sportGroup_id = (
    SELECT sg.id
    FROM sportGroup sg
             JOIN sports s ON sg.sport_id = s.id
    WHERE sg.sport_id = (
        SELECT sport_id
        FROM sportGroup
        WHERE id = 2
    )
      AND sg.id != 2
    LIMIT 1
)
WHERE sportGroup_id = 2;

UPDATE taxesPayment
SET group_id = (
    SELECT sg.id
    FROM sportGroup sg
             JOIN sports s ON sg.sport_id = s.id
    WHERE sg.sport_id = (
        SELECT sport_id
        FROM sportGroup
        WHERE id = 2
    )
      AND sg.id != 2
    LIMIT 1
)
WHERE group_id = 2;

DELETE FROM sportGroup WHERE id = 2;
SELECT * FROM sportGroup;



delimiter |
create procedure getAllSportGroups()
    begin
        select sg.location as locationOfGroup,
        sg.dayOfWeek as trainingDay,
        sg.hourOfTraining as trainingHour,
        sp.name as SportName
        From sportGroup as sg join sports as sp
        ON sg.sport_id = sp.id;
    end |
    delimiter ;
    call getAllSportGroups();


















CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Accounts (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    Balance DECIMAL(15, 2) NOT NULL,
    AccountType ENUM('Savings', 'Checking') NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

INSERT INTO Customers (FirstName, LastName, Email)
VALUES
    ('Pesho', 'Aleksandrov', 'peshosheiha@example.com'),
    ('Misho', 'Mihov', 'mmihov@example.com'),
    ('Disho', 'Ivanov', 'DIvanov@example.com'),
    ('Petrun', 'Petkov', 'BigPP@example.com');

INSERT INTO Accounts (CustomerID, Balance, AccountType)
VALUES
    (1, 5000.00, 'Checking'),
    (1, 5000.00, 'Savings'),
    (2, 10000.00, 'Checking'),
    (2, 10000.00, 'Savings'),
    (3, 7500.50, 'Checking'),
    (3, 7500.50, 'Savings'),
    (4, 2000.00, 'Checking'),
    (4, 2000.00, 'Savings');



DELIMITER $$

CREATE PROCEDURE usp_transfer_money(
    IN from_account_id INT,
    IN to_account_id INT,
    IN transfer_amount DECIMAL(19, 4)
)
BEGIN
    START TRANSACTION;

    IF transfer_amount > 0 AND
       from_account_id <> to_account_id AND
       (SELECT COUNT(*) FROM accounts WHERE AccountID = from_account_id) > 0 AND
       (SELECT COUNT(*) FROM accounts WHERE AccountID = to_account_id) > 0 AND
       (SELECT balance FROM accounts WHERE AccountID = from_account_id) >= transfer_amount THEN

        UPDATE accounts
        SET balance = balance - transfer_amount
        WHERE AccountID = from_account_id;

        UPDATE accounts
        SET balance = balance + transfer_amount
        WHERE AccountID = to_account_id;

        COMMIT;
    ELSE
        ROLLBACK;
    END IF;
END$$

DELIMITER ;


SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS FullName,
    c.Email,
    a.AccountID,
    a.AccountType,
    a.Balance
FROM
    Customers c
        JOIN
    Accounts a ON c.CustomerID = a.CustomerID;

CALL usp_transfer_money(5, 2, 100.00);




delimiter |
CREATE procedure checkMonthTax(IN studId INT, IN groupId INT,
                               IN paymentMonth INT, IN paymentYear INT)
BEGIN
    DECLARE result char(1);
    SET result = 0;
    IF( (SELECT paymentAmount
         FROM taxesPayment
         WHERE student_id = studId
           AND group_id = groupId
           AND MONTH = paymentMonth
           AND year = paymentYear) IS NOT NULL)
    THEN
        SET result = 1;
    ELSE
        SET result = 0;
    END IF;
    SELECT result as IsTaxPayed;
end;
|
delimiter ;
CALL checkMonthTax(1, 1, 1, 2021);




delimiter |
CREATE procedure getPaymentPeriod(IN studId INT, IN groupId INT, IN paymentYear INT)
BEGIN
    DECLARE countOfMonths int;
    DECLARE monthStr VARCHAR(10);
    DECLARE yearStr varchar(10);
    SET monthStr = 'MONTH';
    SET yearStr = 'YEAR';

    SELECT COUNT(*)
    INTO countOfMonths
    FROM taxesPayment
    WHERE student_id = studId
      AND group_id = groupId
      AND year = paymentYear;

    CASE countOfMonths
        WHEN 0 THEN SELECT 'This student has not paid for this group/year!' as PAYMENT_PERIOD;
        WHEN 1 THEN SELECT concat('ONE_', monthStr) as PAYMENT_PERIOD;
        WHEN 3 THEN SELECT concat('THREE_',monthStr, 'S') as PAYMENT_PERIOD;
        WHEN 6 THEN SELECT concat('SIX_',monthStr,'S') as PAYMENT_PERIOD;
        WHEN 12 THEN SELECT yearStr as PAYMENT_PERIOD;
        ELSE
            SELECT concat(countOfMonths,monthStr,'S') as PAYMENT_PERIOD;
        END CASE;
END;
|
DELIMITER ;

CALL getPaymentPeriod(1, 1, 2020);


DELIMITER |
CREATE PROCEDURE getAllPaymentsAmount(IN firstMonth INT, IN secMonth INT, IN paymentYear INT, IN studId INT)
BEGIN
    DECLARE iterator int;
    DECLARE totalSum DECIMAL(10,2) DEFAULT 0;

    IF(firstMonth >= secMonth)
    THEN
        SELECT 'Please enter correct months!' as RESULT;
    ELSE IF((SELECT COUNT(*)
             FROM taxesPayment
             WHERE student_id = studId) = 0)
    THEN SELECT 'Please enter correct student_id!' as RESULT;
    ELSE

        SELECT SUM(paymentAmount) INTO totalSum
        FROM taxesPayment
        WHERE student_id = studId
          AND year = paymentYear
          AND month BETWEEN firstMonth AND secMonth;


        SET iterator = firstMonth;

        WHILE(iterator >= firstMonth AND iterator <= secMonth)
            DO
                SELECT student_id, group_id, paymentAmount, month, totalSum AS total_payment_sum
                FROM taxesPayment
                WHERE student_id = studId
                  AND year = paymentYear
                  AND month = iterator;

                SET iterator = iterator + 1;
            END WHILE;


    END IF;
    END IF;
END;
|
DELIMITER ;

CALL getAllPaymentsAmount(3, 6, 2024, 1);


DROP PROCEDURE IF EXISTS getAllPaymentsAmount;

DELIMITER //
CREATE PROCEDURE getAllPaymentsAmount(
    IN firstMonth INT,
    IN secMonth INT,
    IN paymentYear INT,
    IN studId INT
)
BEGIN
    DECLARE total_amount DOUBLE DEFAULT 0;

    IF (firstMonth >= secMonth) THEN
        SELECT 'Please enter correct months!' AS RESULT;

    ELSEIF (
               SELECT COUNT(*) FROM taxespayment WHERE student_id = studId
           ) = 0 THEN
        SELECT 'Please enter correct student_id!' AS RESULT;

    ELSE
        DROP TEMPORARY TABLE IF EXISTS tempTbl;
        CREATE TEMPORARY TABLE tempTbl (
            student_id INT,
            group_id INT,
            paymentamount DOUBLE,
            month INT,
            year YEAR,
            dateofPayment DATETIME,
            location VARCHAR(255),
            dayOfWeek VARCHAR(20),
            sport VARCHAR(255),
            coach VARCHAR(255)
        ) ENGINE = MEMORY;

        INSERT INTO tempTbl
        SELECT
            tp.student_id,
            tp.group_id,
            tp.paymentamount,
            tp.month,
            tp.year,
            tp.dateofPayment,
            sg.location,
            sg.dayOfWeek,
            sp.name AS sport,
            c.name AS coach
        FROM taxespayment tp
                 JOIN sportGroup sg ON tp.group_id = sg.id
                 JOIN sports sp ON sg.sport_id = sp.id
                 JOIN coaches c ON sg.coaches_id = c.id
        WHERE tp.student_id = studId
          AND tp.year = paymentYear
          AND tp.month BETWEEN firstMonth AND secMonth;

        SELECT * FROM tempTbl;
        SELECT CONCAT('Total amount: ', SUM(paymentamount)) AS TOTAL_SUM
        FROM tempTbl;
    END IF;
END;
//
DELIMITER ;


CALL getAllPaymentsAmount(3, 5, 2024, 1);

SELECT * FROM taxesPayment WHERE student_id = 1;