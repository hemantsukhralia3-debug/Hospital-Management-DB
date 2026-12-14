-- Database, Tables, constraints and ALTER TABLE

DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;



USE hospital_db;

CREATE TABLE department (
    dept_id     INT AUTO_INCREMENT PRIMARY KEY,
    dept_name   VARCHAR(50) NOT NULL UNIQUE,
    floor_no    INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id    INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name  VARCHAR(60) NOT NULL,
    specialty    VARCHAR(50) NOT NULL,
    phone        VARCHAR(15) UNIQUE,
    salary       DECIMAL(10,2) CHECK (salary > 0),
    dept_id      INT NOT NULL,
    senior_id    INT NULL,              -- self reference (for self join)
    FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    FOREIGN KEY (senior_id) REFERENCES doctor(doctor_id)
);

CREATE TABLE patient (
    patient_id    INT AUTO_INCREMENT PRIMARY KEY,
    patient_name  VARCHAR(60) NOT NULL,
    dob           DATE NOT NULL,
    gender        CHAR(1) CHECK (gender IN ('M','F','O')),
    phone         VARCHAR(15),
    city          VARCHAR(40) DEFAULT 'Unknown'
);

CREATE TABLE room (
    room_no       INT PRIMARY KEY,
    room_type     VARCHAR(20) NOT NULL CHECK (room_type IN ('General','Private','ICU')),
    charge_per_day DECIMAL(8,2) NOT NULL,
    status        VARCHAR(10) NOT NULL DEFAULT 'Free'
);

CREATE TABLE appointment (
    appt_id     INT AUTO_INCREMENT PRIMARY KEY,
    patient_id  INT NOT NULL,
    doctor_id   INT NOT NULL,
    appt_date   DATE NOT NULL,
    appt_time   TIME NOT NULL,
    status      VARCHAR(15) NOT NULL DEFAULT 'Scheduled',
    UNIQUE (doctor_id, appt_date, appt_time),   -- no double booking
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id)  REFERENCES doctor(doctor_id)
);

CREATE TABLE admission (
    admission_id   INT AUTO_INCREMENT PRIMARY KEY,
    patient_id     INT NOT NULL,
    room_no        INT NOT NULL,
    admit_date     DATE NOT NULL,
    discharge_date DATE NULL,
    CHECK (discharge_date IS NULL OR discharge_date >= admit_date),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (room_no)    REFERENCES room(room_no)
);

CREATE TABLE medicine (
    medicine_id   INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(60) NOT NULL,
    unit_price    DECIMAL(8,2) NOT NULL
);

-- Junction table: many-to-many between appointment and medicine
CREATE TABLE prescription (
    appt_id     INT,
    medicine_id INT,
    quantity    INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (appt_id, medicine_id),          -- composite key
    FOREIGN KEY (appt_id)     REFERENCES appointment(appt_id) ON DELETE CASCADE,
    FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id)
);

CREATE TABLE bill (
    bill_id     INT AUTO_INCREMENT PRIMARY KEY,
    patient_id  INT NOT NULL,
    amount      DECIMAL(10,2) NOT NULL,
    bill_date   DATE NOT NULL,
    paid        BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

-- ALTER TABLE: add, modify, drop a column
ALTER TABLE patient ADD email VARCHAR(80);
ALTER TABLE patient MODIFY email VARCHAR(100);
ALTER TABLE patient DROP COLUMN email;
ALTER TABLE patient ADD blood_group VARCHAR(3);
