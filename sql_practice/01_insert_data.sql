-- Sample data (made-up names)
USE hospital_db;

INSERT INTO department (dept_name, floor_no) VALUES
('Cardiology',1), ('Neurology',2), ('Orthopedics',3), ('Pediatrics',1), ('Dermatology',2);

INSERT INTO doctor (doctor_name, specialty, phone, salary, dept_id, senior_id) VALUES
('Dr. Anil Sharma','Cardiologist','9000000001',180000,1,NULL),
('Dr. Priya Verma','Cardiologist','9000000002',140000,1,1),
('Dr. Rahul Singh','Neurologist','9000000003',175000,2,NULL),
('Dr. Neha Gupta','Orthopedic Surgeon','9000000004',160000,3,NULL),
('Dr. Imran Khan','Pediatrician','9000000005',120000,4,NULL),
('Dr. Kavya Iyer','Neurologist','9000000006',130000,2,3);

INSERT INTO patient (patient_name, dob, gender, phone, city, blood_group) VALUES
('Ramesh Kumar','1975-04-12','M','9100000001','Prayagraj','B+'),
('Sunita Devi','1988-09-23','F','9100000002','Chitrakoot','O+'),
('Aman Yadav','2015-01-05','M','9100000003','Banda','A+'),
('Pooja Mishra','1999-07-19','F','9100000004','Prayagraj','AB+'),
('Mohd. Faiz','1962-11-30','M','9100000005','Kanpur','O-'),
('Anjali Patel','2001-03-08','F','9100000006','Satna','B-'),
('Vikas Tiwari','1993-12-14','M','9100000007','Banda','A+');   -- never visits (for outer joins)

INSERT INTO room VALUES
(101,'General',1000,'Free'), (102,'General',1000,'Free'),
(201,'Private',3000,'Occupied'), (202,'Private',3000,'Free'),
(301,'ICU',8000,'Occupied');

INSERT INTO appointment (patient_id, doctor_id, appt_date, appt_time, status) VALUES
(1,1,'2026-11-02','10:00','Completed'),
(2,4,'2026-11-05','11:00','Completed'),
(3,5,'2026-11-10','09:30','Completed'),
(4,3,'2026-11-15','12:00','Completed'),
(5,1,'2026-11-20','10:30','Completed'),
(1,2,'2026-12-01','16:00','Completed'),
(6,3,'2026-12-18','11:30','Scheduled'),
(2,4,'2026-12-20','14:00','Scheduled');

INSERT INTO admission (patient_id, room_no, admit_date, discharge_date) VALUES
(2,101,'2026-11-05','2026-11-08'),
(1,201,'2026-12-10',NULL),
(5,301,'2026-12-11',NULL);

INSERT INTO medicine (medicine_name, unit_price) VALUES
('Aspirin 75mg',2.00), ('Paracetamol 500mg',1.50), ('Calcium Tablet',5.00),
('Atorvastatin 10mg',8.00), ('Cetirizine 10mg',3.00);

INSERT INTO prescription VALUES
(1,1,30), (1,4,30), (2,3,60), (2,2,10), (3,2,6), (4,2,15), (5,4,30), (6,1,15);

INSERT INTO bill (patient_id, amount, bill_date, paid) VALUES
(1,2500,'2026-11-02',TRUE), (2,12000,'2026-11-08',TRUE), (3,600,'2026-11-10',TRUE),
(4,1500,'2026-11-15',FALSE), (5,3200,'2026-11-20',FALSE), (1,900,'2026-12-01',TRUE);
