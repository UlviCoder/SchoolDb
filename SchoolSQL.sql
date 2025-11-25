CREATE TABLE Students(
	Id UNIQUEIDENTIFIER DEFAULT NEWID() PRIMARY KEY,
	Fullname NVARCHAR(100),
	Age INT CHECK(Age > 6 AND Age < 20),
	Email VARCHAR(100) UNIQUE,
	Score INT DEFAULT 0 CHECK(SCORE > 0 AND SCORE <= 100)
);

ALTER TABLE Students
ALTER COLUMN Email VARCHAR(100)

--1)
INSERT INTO Students(Fullname, Age, Email, Score)
VALUES
('Ülvi Abbaslı', 19, 'ulvi3457abbasli@gmail.com', 65),
('Elçin Qasımov', 18, 'elcinqasimli@gmail.com', 85),
('Nicat Bağırzadə', 13, 'nic12at@gmail.com', 35),
('Maksud Əliyev', 13, 'masab1221@gmail.com', 25),
('Tural Abbaslı', 11, 'turab666@gmail.com', 15);

--2)
ALTER TABLE Students
ADD PhoneNumber varchar(100)

Update Students
SET PhoneNumber = CASE
	WHEN FullName = 'Ülvi Abbaslı' THEN '055-478-59-69'
	WHEN FullName = 'Elçin Qasımov' THEN '055-605-35-15'
	WHEN FullName = 'Nicat Bağırzadə' THEN '077-701-11-01'
	WHEN FullName = 'Maksud Əliyev' THEN '051-312-02-12'
	WHEN FullName = 'Tural Abbaslı' THEN '077-548-68-38'
END;


--3)
Update Students
SET Email = CASE
	WHEN Score > 90 THEN 'samir@gmail.com'
END;

--4)
DELETE from Students
WHERE Age < 10

--5)
ALTER TABLE Students
ADD CONSTRAINT Score CHECK(Score % 5 = 0)

--6)
CREATE TABLE TopStudents (
    Id UNIQUEIDENTIFIER PRIMARY KEY,
    Fullname NVARCHAR(100),
    Score INT
);

UPDATE Students
SET Score = 95
WHERE Fullname = 'Ülvi Abbaslı'

INSERT INTO TopStudents(Id, Fullname, Score)
SELECT Id, Fullname, Score
FROM Students
WHERE Score > 90;





Select * from Students