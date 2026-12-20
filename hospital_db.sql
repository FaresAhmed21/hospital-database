-- =====================================
-- Hospital Database Project
-- =====================================

DROP DATABASE IF EXISTS hospital_db;

CREATE DATABASE hospital_db;
USE hospital_db;

-- =====================================
-- TABLES
-- =====================================

-- patient info
CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    age INT
);

-- departments
CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    departmentname VARCHAR(50) NOT NULL
);

-- doctors table
CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50),

    -- relation with department
    department_id INT,

    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

-- appointments table
CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,

    patient_id INT,
    doctor_id INT,

    appointment_date DATE,
    appointment_time TIME,

    FOREIGN KEY (patient_id)
        REFERENCES Patient(patient_id),

    FOREIGN KEY (doctor_id)
        REFERENCES Doctor(doctor_id),

    -- stop double booking
    UNIQUE (doctor_id, appointment_date, appointment_time)
);

-- medical records
CREATE TABLE Medical_Record (
    record_id INT PRIMARY KEY,

    patient_id INT,
    appointment_id INT,

    diagnosis VARCHAR(50),
    treatment VARCHAR(50),
    record_date DATE,

    FOREIGN KEY (patient_id)
        REFERENCES Patient(patient_id),

    FOREIGN KEY (appointment_id)
        REFERENCES Appointment(appointment_id)
);

-- =====================================
-- INSERT DATA
-- =====================================

-- departments
INSERT INTO Department VALUES
(1,'Cardiology'),
(2,'Dermatology'),
(3,'Neurology'),
(4,'Orthopedics'),
(5,'Pediatrics'),
(6,'Oncology'),
(7,'Radiology'),
(8,'Urology'),
(9,'Psychiatry'),
(10,'Gastroenterology'),
(11,'Ophthalmology'),
(12,'ENT'),
(13,'General Surgery'),
(14,'Internal Medicine'),
(15,'Hematology'),
(16,'Endocrinology'),
(17,'Nephrology'),
(18,'Pulmonology'),
(19,'Rheumatology'),
(20,'Gynecology');

-- doctors
INSERT INTO Doctor VALUES
(1,'Dr Fares','Cardiologist',1),
(2,'Dr Raed','Dermatologist',2),
(3,'Dr Ali','Neurologist',3),
(4,'Dr Alaa','Orthopedic',4),
(5,'Dr Ahmed','Pediatrician',5),
(6,'Dr Laila','Oncologist',6),
(7,'Dr Khaled','Radiologist',7),
(8,'Dr Dina','Urologist',8),
(9,'Dr Omar','Psychiatrist',9),
(10,'Dr Nour','Gastroenterologist',10),
(11,'Dr Karim','Ophthalmologist',11),
(12,'Dr Salma','ENT Specialist',12),
(13,'Dr Mahmoud','Surgeon',13),
(14,'Dr Huda','Internist',14),
(15,'Dr Moaz','Hematologist',15),
(16,'Dr Aya','Endocrinologist',16),
(17,'Dr Amr','Nephrologist',17),
(18,'Dr Rania','Pulmonologist',18),
(19,'Dr Tamer','Rheumatologist',19),
(20,'Dr Mostafa','Gynecologist',20);

-- patient records
INSERT INTO Patient VALUES
(1,'Ali Ahmed','01011111111',22),
(2,'Sara Mohamed','01122222222',25),
(3,'Omar Khaled','01233333333',30),
(4,'Mona Adel','01044444444',28),
(5,'Hassan Ali','01155555555',35),
(6,'ziad Ahmed','01266666666',21), -- forgot to capitalize here lol
(7,'Khaled Samy','01077777777',40),
(8,'Laila Hassan','01188888888',27),
(9,'Youssef Ali','01299999999',33),
(10,'Dina Omar','01010101010',29),
(11,'Karim Nabil','01120202020',31),
(12,'Salma Tarek','01230303030',24),
(13,'Mahmoud Adel','01040404040',36),
(14,'Huda Ali','01150505050',26),
(15,'Mostafa Samir','01260606060',38),
(16,'Aya Khaled','01070707070',23),
(17,'Amr Ahmed','01180808080',45),
(18,'Rania Said','01290909090',32),
(19,'Tamer Ali','01011112222',50),
(20,'Heba Nabil','01122223333',28);

-- =====================================
-- APPOINTMENTS
-- =====================================

INSERT INTO Appointment VALUES

-- doctor 1
(1,1,1,'2026-05-01','10:00:00'),
(2,2,1,'2026-05-01','11:00:00'),
(3,3,1,'2026-05-01','12:00:00'),

-- doctor 2
(4,4,2,'2026-05-02','10:00:00'),
(5,5,2,'2026-05-02','11:00:00'),

-- doctor 3
(6,6,3,'2026-05-03','09:00:00'),
(7,7,3,'2026-05-03','10:00:00'),

-- another day for fares
(8,8,1,'2026-05-04','10:00:00'),
(9,9,1,'2026-05-04','11:00:00'),

-- more appointments
(10,10,4,'2026-05-05','10:00:00'),
(11,11,4,'2026-05-05','11:00:00'),
(12,12,5,'2026-05-06','12:00:00'),
(13,13,5,'2026-05-06','13:00:00'),
(14,14,6,'2026-05-07','10:00:00'),
(15,15,6,'2026-05-07','11:00:00'),
(16,16,7,'2026-05-08','09:00:00'),
(17,17,7,'2026-05-08','10:00:00'),
(18,18,8,'2026-05-09','11:00:00'),
(19,19,8,'2026-05-09','12:00:00'),
(20,20,9,'2026-05-10','10:00:00');

-- =====================================
-- MEDICAL RECORDS
-- =====================================

INSERT INTO Medical_Record VALUES
(1,1,1,'Fever','Antibiotics','2026-05-01'),
(2,2,2,'Rash','Ointment','2026-05-01'),
(3,3,3,'Migraine','Painkillers','2026-05-02'),
(4,4,4,'Fracture','Cast','2026-05-02'),
(5,5,5,'Cough','Syrup','2026-05-03'),
(6,6,6,'Checkup','None','2026-05-03'),
(7,7,7,'X-Ray','Review','2026-05-04'),
(8,8,8,'Infection','Antibiotics','2026-05-04'),
(9,9,9,'Anxiety','Therapy','2026-05-05'),
(10,10,10,'Stomach ache','Antacid','2026-05-05'),
(11,11,11,'Blurry vision','Glasses','2026-05-06'),
(12,12,12,'Ear pain','Drops','2026-05-06'),
(13,13,13,'Surgery Prep','Tests','2026-05-07'),
(14,14,14,'Flu','Rest','2026-05-07'),
(15,15,15,'Anemia','Iron','2026-05-08'),
(16,16,16,'Diabetes','Insulin','2026-05-08'),
(17,17,17,'Kidney stone','Water','2026-05-09'),
(18,18,18,'Asthma','Inhaler','2026-05-09'),
(19,19,19,'Joint pain','Exercise','2026-05-10'),
(20,20,20,'Pregnancy','Vitamins','2026-05-10');

-- =====================================
-- CRUD OPERATIONS
-- =====================================

SELECT * FROM Patient;

-- test insert
INSERT INTO Patient VALUES
(21,'samir essam','01005888821',20);

-- update after insertion
UPDATE Patient
SET age = 21
WHERE patient_id = 21;

-- removing temp record
DELETE FROM Patient
WHERE patient_id = 21;

-- =====================================
-- JOINS
-- =====================================

-- appointments with doctor + patient names
SELECT
    P.patient_name,
    D.doctor_name,
    A.appointment_date,
    A.appointment_time
FROM Appointment A
JOIN Patient P
    ON A.patient_id = P.patient_id
JOIN Doctor D
    ON A.doctor_id = D.doctor_id;

-- doctors with departments
SELECT
    D.doctor_name,
    Dept.departmentname
FROM Doctor D
JOIN Department Dept
    ON D.department_id = Dept.department_id;

-- =====================================
-- STORED PROCEDURE
-- =====================================

DELIMITER //

CREATE PROCEDURE GetPatientHistory(IN p_id INT)
BEGIN

    -- maybe add sorting later
    SELECT *
    FROM Medical_Record
    WHERE patient_id = p_id;

END //

DELIMITER ;

CALL GetPatientHistory(10);

-- =====================================
-- SUBQUERY
-- =====================================

SELECT doctor_name
FROM Doctor
WHERE doctor_id IN (

    SELECT doctor_id
    FROM Appointment
    GROUP BY doctor_id
    HAVING COUNT(*) > 1

);

-- =====================================
-- AGGREGATE FUNCTION
-- =====================================

SELECT
    D.doctor_name,
    COUNT(A.appointment_id) AS total_appointments
FROM Appointment A
JOIN Doctor D
    ON A.doctor_id = D.doctor_id
GROUP BY D.doctor_name;

-- =====================================
-- INDEX
-- =====================================

CREATE INDEX idx_appointment_doctor_date
ON Appointment(doctor_id, appointment_date);

-- =====================================
-- SEARCH FEATURE
-- =====================================

SELECT
    P.patient_name,
    A.appointment_time
FROM Appointment A
JOIN Patient P
    ON A.patient_id = P.patient_id
JOIN Doctor D
    ON A.doctor_id = D.doctor_id
WHERE D.doctor_name = 'Dr Fares'
AND A.appointment_date = '2026-05-01';

-- =====================================
-- CHECK CONSTRAINT
-- =====================================
-- trigger to stop invalid appointment times

DELIMITER //

CREATE TRIGGER check_time
BEFORE INSERT ON Appointment
FOR EACH ROW
BEGIN

    IF NEW.appointment_time < '08:00:00'
    OR NEW.appointment_time > '18:00:00' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'invalid appointment time';

    END IF;

END //

DELIMITER ;
ALTER TABLE Appointment
ADD CONSTRAINT chk_time
CHECK (
    appointment_time BETWEEN '08:00:00'
    AND '18:00:00'
);

-- =====================================
-- USERS + PERMISSIONS
-- =====================================

CREATE USER 'admin'@'localhost'
IDENTIFIED BY 'Admin123!';

GRANT ALL PRIVILEGES
ON hospital_db.*
TO 'admin'@'localhost';

CREATE USER 'user'@'localhost'
IDENTIFIED BY 'User123!';

GRANT SELECT
ON hospital_db.*
TO 'user'@'localhost';

-- Applied during booking to ensure rollback
START TRANSACTION;

INSERT INTO Appointment
VALUES (21,1,1,'2026-05-11','11:00:00');

COMMIT;
-- simple notification trigger

DELIMITER //
-- notify
CREATE TRIGGER booking_message
AFTER INSERT ON Appointment
FOR EACH ROW
BEGIN

    SELECT 'appointment booked successfully';

END //

DELIMITER ;
