-- Combined relation, then decomposition into tables
USE hospital_nf;

CREATE TABLE combined (
    dept_id INT,
    dept_name VARCHAR(50),
    floor_no INT,
    doctor_id INT,
    doctor_name VARCHAR(60),
    specialty VARCHAR(50),
    doctor_phone VARCHAR(15),
    salary DECIMAL(10,2),
    senior_id INT,
    patient_id INT,
    patient_name VARCHAR(60),
    dob DATE,
    gender CHAR(1),
    patient_phone VARCHAR(15),
    city VARCHAR(40),
    blood_group VARCHAR(3),
    appt_id INT,
    appt_date DATE,
    appt_time TIME,
    appt_status VARCHAR(15),
    medicine_id INT,
    medicine_name VARCHAR(60),
    unit_price DECIMAL(8,2),
    quantity INT,
    room_no INT,
    room_type VARCHAR(20),
    charge_per_day DECIMAL(8,2),
    room_status VARCHAR(10),
    admission_id INT,
    admit_date DATE,
    discharge_date DATE,
    bill_id INT,
    amount DECIMAL(10,2),
    bill_date DATE,
    paid BOOLEAN
);

INSERT INTO combined VALUES
(1,'Cardiology',1,1,'Dr. Anil Sharma','Cardiologist','9000000001',180000,NULL,1,'Ramesh Kumar','1975-04-12','M','9100000001','Prayagraj','B+',1,'2026-11-02','10:00','Completed',1,'Aspirin',2,30,201,'Private',3000,'Free',1,'2026-11-02','2026-11-04',1,6000,'2026-11-04',1),
(1,'Cardiology',1,1,'Dr. Anil Sharma','Cardiologist','9000000001',180000,NULL,1,'Ramesh Kumar','1975-04-12','M','9100000001','Prayagraj','B+',1,'2026-11-02','10:00','Completed',4,'Atorvastatin',8,30,201,'Private',3000,'Free',1,'2026-11-02','2026-11-04',1,6000,'2026-11-04',1),
(2,'Neurology',2,3,'Dr. Rahul Singh','Neurologist','9000000003',175000,NULL,2,'Sunita Devi','1988-09-23','F','9100000002','Chitrakoot','O+',2,'2026-11-09','11:00','Completed',2,'Paracetamol',1.5,10,101,'General',1000,'Free',2,'2026-11-08','2026-11-10',2,2000,'2026-11-10',1),
(1,'Cardiology',1,2,'Dr. Priya Verma','Cardiologist','9000000002',140000,1,1,'Ramesh Kumar','1975-04-12','M','9100000001','Prayagraj','B+',3,'2026-12-12','16:00','Completed',1,'Aspirin',2,15,301,'ICU',8000,'Occupied',3,'2026-12-11',NULL,3,900,'2026-12-12',0);

-- Load each normalized table by projecting the combined relation
INSERT INTO department (dept_id, dept_name, floor_no)
SELECT DISTINCT dept_id, dept_name, floor_no FROM combined;
INSERT INTO doctor (doctor_id, doctor_name, specialty, doctor_phone, salary, dept_id, senior_id)
SELECT doctor_id, doctor_name, specialty, doctor_phone, salary, dept_id, senior_id FROM (SELECT DISTINCT doctor_id, doctor_name, specialty, doctor_phone, salary, dept_id, senior_id FROM combined) x ORDER BY senior_id IS NOT NULL;
INSERT INTO patient (patient_id, patient_name, dob, gender, patient_phone, city, blood_group)
SELECT DISTINCT patient_id, patient_name, dob, gender, patient_phone, city, blood_group FROM combined;
INSERT INTO appointment (appt_id, patient_id, doctor_id, appt_date, appt_time, appt_status)
SELECT DISTINCT appt_id, patient_id, doctor_id, appt_date, appt_time, appt_status FROM combined;
INSERT INTO medicine (medicine_id, medicine_name, unit_price)
SELECT DISTINCT medicine_id, medicine_name, unit_price FROM combined;
INSERT INTO prescription (appt_id, medicine_id, quantity)
SELECT DISTINCT appt_id, medicine_id, quantity FROM combined;
INSERT INTO room_type (room_type, charge_per_day)
SELECT DISTINCT room_type, charge_per_day FROM combined;
INSERT INTO room (room_no, room_type, room_status)
SELECT DISTINCT room_no, room_type, room_status FROM combined;
INSERT INTO admission (admission_id, patient_id, room_no, admit_date, discharge_date)
SELECT DISTINCT admission_id, patient_id, room_no, admit_date, discharge_date FROM combined;
INSERT INTO bill (bill_id, patient_id, amount, bill_date, paid)
SELECT DISTINCT bill_id, patient_id, amount, bill_date, paid FROM combined;
INSERT INTO key_link (appt_id, medicine_id, admission_id, bill_id)
SELECT DISTINCT appt_id, medicine_id, admission_id, bill_id FROM combined;
