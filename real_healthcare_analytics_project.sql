create database real_healthcare_analytics_projects; 
use real_healthcare_analytics_projects; 
CREATE TABLE Patients (
    patient_id INT,
    name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(100),
    phone VARCHAR(20),
    registration_date DATE
);

CREATE TABLE Doctors (
    doctor_id INT,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    experience INT,
    hospital_branch VARCHAR(100)
);

CREATE TABLE Appointments (
    appointment_id INT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(50)
);

CREATE TABLE Admissions (
    admission_id INT,
    patient_id INT,
    doctor_id INT,
    admission_date DATE,
    discharge_date DATE,
    room_type VARCHAR(50)
);

CREATE TABLE Treatments (
    treatment_id INT,
    admission_id INT,
    treatment_name VARCHAR(100),
    treatment_cost DECIMAL(10,2)
);

CREATE TABLE Billing (
    bill_id INT,
    patient_id INT,
    total_amount DECIMAL(10,2),
    insurance_claim VARCHAR(20),
    payment_status VARCHAR(50)
);

CREATE TABLE Feedbackk (
    feedback_id INT,
    patient_id INT,
    doctor_id INT,
    rating INT,
    comments TEXT
);

INSERT INTO Patients VALUES
(1,'Rahul Sharma','Male',34,'Mumbai','9876543210','2024-01-12'),
(2,'Priya Mehta','Female',NULL,'Delhi','','2024-02-20'),
(3,'Amit Singh','Male',29,'Mumbai','9876543211','2024-03-05'),
(4,'Neha Patel','Female',45,'Ahmedabad','9876543212','2024-03-10'),
(5,'Raj Kumar','Male',60,'Delhi',NULL,'2024-04-15'),
(6,'Anita Desai','Female',38,'Surat','9876543213','2024-04-18'),
(7,'Vikram Shah','Male',50,'Ahmedabad','9876543214','2024-04-22'),
(8,'Sneha Joshi','Female',27,'Pune','','2024-05-02'),
(9,'Arjun Kapoor','Male',41,'Mumbai','9876543215','2024-05-10'),
(10,'Kiran Patel','Female',35,'Surat',NULL,'2024-05-12'),
(11,'Manoj Verma','Male',48,'Delhi','9876543216','2024-05-15'),
(12,'Ritu Sharma','Female',32,'Jaipur','9876543217','2024-05-18'),
(13,'Suresh Nair','Male',55,'Kochi','','2024-06-01'),
(14,'Pooja Singh','Female',NULL,'Mumbai','9876543218','2024-06-03'),
(15,'Deepak Yadav','Male',44,'Lucknow',NULL,'2024-06-10'),
(16,'Meera Iyer','Female',29,'Chennai','9876543219','2024-06-12'),
(17,'Rakesh Gupta','Male',37,'Delhi','','2024-06-20'),
(18,'Anjali Sharma','Female',31,'Mumbai','9876543220','2024-07-01'),
(19,'Sunil Patel','Male',52,'Ahmedabad','9876543221','2024-07-05'),
(20,'Kavita Joshi','Female',NULL,'Pune','','2024-07-08');

INSERT INTO Doctors VALUES
(1,'Dr. Raj Mehta','Cardiology',12,'Mumbai'),
(2,'Dr. Anil Kapoor','Neurology',10,'Delhi'),
(3,'Dr. Neha Shah','Dermatology',8,'Ahmedabad'),
(4,'Dr. Karan Singh','Orthopedic',15,'Mumbai'),
(5,'Dr. Priya Nair','Pediatrics',7,'Kochi'),
(6,'Dr. Vivek Sharma','Cardiology',14,'Delhi'),
(7,'Dr. Amit Patel','Orthopedic',11,'Surat'),
(8,'Dr. Pooja Verma','Gynecology',9,'Jaipur'),
(9,'Dr. Rakesh Gupta','General Medicine',13,'Lucknow'),
(10,'Dr. Sneha Iyer','Dermatology',6,'Chennai'),
(11,'Dr. Rahul Joshi','Neurology',16,'Pune'),
(12,'Dr. Kunal Shah','Cardiology',12,'Ahmedabad'),
(13,'Dr. Ananya Singh','Pediatrics',5,'Delhi'),
(14,'Dr. Arvind Nair','Orthopedic',18,'Kochi'),
(15,'Dr. Kavita Patel','Gynecology',10,'Surat'),
(16,'Dr. Manish Verma','Cardiology',9,'Lucknow'),
(17,'Dr. Deepak Yadav','General Medicine',11,'Mumbai'),
(18,'Dr. Sunita Mehta','Dermatology',7,'Delhi'),
(19,'Dr. Vikram Shah','Neurology',13,'Ahmedabad'),
(20,'Dr. Anita Kapoor','Pediatrics',6,'Pune');

INSERT INTO Appointments VALUES
(1,1,1,'2024-05-01','Completed'),
(2,2,3,'2024-05-02','completed'),
(3,3,4,'2024-05-02','Cancelled'),
(4,4,2,'2024-05-03','completed'),
(5,5,5,'2024-05-04','Completed'),
(6,6,7,'2024-05-04','cancelled'),
(7,7,8,'2024-05-05','Completed'),
(8,8,6,'2024-05-05','completed'),
(9,9,1,'2024-05-06','Completed'),
(10,10,3,'2024-05-07','Completed'),
(11,11,2,'2024-05-07','completed'),
(12,12,4,'2024-05-08','Cancelled'),
(13,13,5,'2024-05-09','Completed'),
(14,14,6,'2024-05-10','completed'),
(15,15,7,'2024-05-10','Completed'),
(16,16,8,'2024-05-11','Completed'),
(17,17,9,'2024-05-12','Completed'),
(18,18,10,'2024-05-12','cancelled'),
(19,19,11,'2024-05-13','Completed'),
(20,20,12,'2024-05-14','completed');

INSERT INTO Admissions VALUES
(1,1,1,'2024-05-01','2024-05-05','Private'),
(2,2,3,'2024-05-02','2024-05-04','General'),
(3,3,4,'2024-05-03','2024-05-06','ICU'),
(4,4,2,'2024-05-04','2024-05-08','Private'),
(5,5,5,'2024-05-05','2024-05-09','General'),
(6,6,7,'2024-05-06','2024-05-10','ICU'),
(7,7,8,'2024-05-07','2024-05-09','Private'),
(8,8,6,'2024-05-08','2024-05-11','General'),
(9,9,1,'2024-05-09','2024-05-13','ICU'),
(10,10,3,'2024-05-10','2024-05-14','Private'),
(11,11,2,'2024-05-11','2024-05-15','General'),
(12,12,4,'2024-05-12','2024-05-16','Private'),
(13,13,5,'2024-05-13','2024-05-17','ICU'),
(14,14,6,'2024-05-14','2024-05-18','General'),
(15,15,7,'2024-05-15','2024-05-19','Private'),
(16,16,8,'2024-05-16','2024-05-20','General'),
(17,17,9,'2024-05-17','2024-05-21','ICU'),
(18,18,10,'2024-05-18','2024-05-22','Private'),
(19,19,11,'2024-05-19','2024-05-23','General'),
(20,20,12,'2024-05-20','2024-05-24','ICU');

INSERT INTO Treatments VALUES
(1,1,'Heart Surgery',50000),
(2,2,'Skin Treatment',5000),
(3,3,'Bone Surgery',35000),
(4,4,'Brain Scan',20000),
(5,5,'Child Vaccination',3000),
(6,6,'Knee Surgery',40000),
(7,7,'Pregnancy Checkup',8000),
(8,8,'General Checkup',2000),
(9,9,'Heart Bypass',70000),
(10,10,'Skin Allergy',6000),
(11,11,'Neurology Test',15000),
(12,12,'Fracture Treatment',12000),
(13,13,'ICU Monitoring',25000),
(14,14,'Diabetes Treatment',9000),
(15,15,'Orthopedic Surgery',45000),
(16,16,'Pregnancy Delivery',60000),
(17,17,'General Checkup',3000),
(18,18,'Skin Laser',10000),
(19,19,'Brain Surgery',80000),
(20,20,'Child Care',4000);



INSERT INTO Billing VALUES
(1,1,55000,'Yes','Paid'),
(2,2,6000,'No','Paid'),
(3,3,38000,'YES','Unpaid'),
(4,4,22000,'Yes','Paid'),
(5,5,3500,'No','paid'),
(6,6,42000,'Yes','Unpaid'),
(7,7,9000,'No','Paid'),
(8,8,2500,'Yes','Paid'),
(9,9,72000,'YES','Paid'),
(10,10,6500,'No','paid'),
(11,11,17000,'Yes','Unpaid'),
(12,12,14000,'Yes','Paid'),
(13,13,27000,'No','Paid'),
(14,14,10000,'Yes','Paid'),
(15,15,47000,'No','Unpaid'),
(16,16,62000,'YES','Paid'),
(17,17,3500,'No','Paid'),
(18,18,12000,'Yes','Paid'),
(19,19,82000,'YES','Unpaid'),
(20,20,4500,'No','Paid');

INSERT INTO Feedbackk VALUES
(1,1,1,5,'Excellent doctor'),
(2,2,3,4,'Good treatment'),
(3,3,4,3,'Average'),
(4,4,2,5,'Very professional'),
(5,5,5,4,'Good service'),
(6,6,7,2,'Slow service'),
(7,7,8,5,'Highly recommended'),
(8,8,6,3,'Okay experience'),
(9,9,1,5,'Great doctor'),
(10,10,3,4,'Satisfied'),
(11,11,2,3,'Average treatment'),
(12,12,4,4,'Good doctor'),
(13,13,5,5,'Excellent'),
(14,14,6,4,'Good'),
(15,15,7,3,'Average'),
(16,16,8,5,'Best doctor'),
(17,17,9,4,'Good service'),
(18,18,10,2,'Not satisfied'),
(19,19,11,5,'Outstanding'),
(20,20,12,4,'Nice hospital');
SET SQL_SAFE_UPDATES = 0;

## Data Cleaning

##Find Missing Values

SELECT * 
FROM Patients
WHERE age IS NULL OR phone IS NULL OR phone='';

## Replace Missing Phone

UPDATE Patients
SET phone = 'Not Provided'
WHERE phone IS NULL OR phone='';

##Replace Missing Age
UPDATE Patients
SET age = (
    SELECT avg_age
    FROM (
        SELECT AVG(age) AS avg_age
        FROM Patients
        WHERE age IS NOT NULL
    ) AS temp
)
WHERE age IS NULL;

##Remove Duplicate Patients

SELECT name, COUNT(*)
FROM Patients
GROUP BY name
HAVING COUNT(*) > 1;

##Exploratory Data Analysis 

##Total Patients

SELECT COUNT(*) FROM Patients;

##Patients by City

SELECT city, COUNT(*) AS total_patients
FROM Patients
GROUP BY city
ORDER BY total_patients DESC;

##Doctor Specialization Count
SELECT specialization, COUNT(*)
FROM Doctors
GROUP BY specialization;

## Business Scenario Queries


##Scenario 1: Most Busy Doctors

SELECT d.doctor_name, COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name
ORDER BY total_appointments DESC;

##Scenario 2: Total Revenue Generated

SELECT SUM(total_amount) AS total_revenue
FROM Billing;

##Scenario 3: Average Treatment Cost

SELECT AVG(treatment_cost)
FROM Treatments;

##Scenario 4: Insurance vs Non Insurance Patients

SELECT insurance_claim, COUNT(*)
FROM Billing
GROUP BY insurance_claim;

##Scenario 5: Top Rated Doctors

SELECT doctor_id, AVG(rating) AS avg_rating
FROM Feedback
GROUP BY doctor_id
ORDER BY avg_rating DESC;

##Step 6: Advanced SQL 
##Window Function Example

##Top performing doctors:

SELECT doctor_id,
       COUNT(*) AS total_patients,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS doctor_rank
FROM Appointments
GROUP BY doctor_id;

##CTE Example

WITH revenue_cte AS (
SELECT patient_id, SUM(total_amount) AS total_spent
FROM Billing
GROUP BY patient_id
)

SELECT *
FROM revenue_cte
WHERE total_spent > 50000;

##1 Which city has the highest number of patients?

SELECT city, COUNT(*) AS total_patients
FROM Patients
GROUP BY city
ORDER BY total_patients DESC;



##2️ which doctor handled the most admissions?

SELECT d.doctor_name, COUNT(a.admission_id) AS total_admissions
FROM Doctors d
JOIN Admissions a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name
ORDER BY total_admissions DESC;


##3️ Which treatment generates the highest revenue?
SELECT treatment_name, SUM(treatment_cost) AS total_revenue
FROM Treatments
GROUP BY treatment_name
ORDER BY total_revenue DESC;



##4  Average hospital stay for patients
SELECT AVG(DATEDIFF(discharge_date, admission_date)) AS avg_stay_days
FROM Admissions;


##5 Total revenue generated by each doctor

SELECT d.doctor_name, SUM(t.treatment_cost) AS revenue
FROM Doctors d
JOIN Admissions a ON d.doctor_id = a.doctor_id
JOIN Treatments t ON a.admission_id = t.admission_id
GROUP BY d.doctor_name
ORDER BY revenue DESC;



##6 Patients who spent the most money

SELECT p.name, SUM(b.total_amount) AS total_spent
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
GROUP BY p.name
ORDER BY total_spent DESC
LIMIT 5;


##7 Insurance vs Non-Insurance Revenue

SELECT insurance_claim,
       SUM(total_amount) AS revenue
FROM Billing
GROUP BY insurance_claim;



##8 Doctor with highest rating

SELECT doctor_id, AVG(rating) AS avg_rating
FROM Feedback
GROUP BY doctor_id
ORDER BY avg_rating DESC;


##9 Most common room type used
SELECT room_type, COUNT(*) AS usage_count
FROM Admissions
GROUP BY room_type
ORDER BY usage_count DESC;


##10 Patients who visited more than once

SELECT patient_id, COUNT(*) AS visit_count
FROM Appointments
GROUP BY patient_id
HAVING COUNT(*) > 1;


##11 Monthly hospital revenue

SELECT MONTH(admission_date) AS month,
       SUM(b.total_amount) AS revenue
FROM Admissions a
JOIN Billing b ON a.patient_id = b.patient_id
GROUP BY MONTH(admission_date)
ORDER BY month;



##12 Rank doctors by number of patients (Window Function)
SELECT doctor_id,
       COUNT(*) AS total_patients,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS doctor_rank
FROM Appointments
GROUP BY doctor_id;

##13 Most common treatment performed

SELECT treatment_name, COUNT(*) AS treatment_count
FROM Treatments
GROUP BY treatment_name
ORDER BY treatment_count DESC
LIMIT 5;


##14  Patients with unpaid bills

SELECT p.name, b.total_amount
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Unpaid';



##15 Top 3 cities generating highest revenue

SELECT p.city,
       SUM(b.total_amount) AS revenue
FROM Patients p
JOIN Billing b
ON p.patient_id = b.patient_id
GROUP BY p.city
ORDER BY revenue DESC
LIMIT 3;
