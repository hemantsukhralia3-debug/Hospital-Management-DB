-- BCNF schema in a separate database, hospital_nf
DROP DATABASE IF EXISTS hospital_nf;
CREATE DATABASE hospital_nf;
USE hospital_nf;

CREATE TABLE department (
    dept_id INT,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    floor_no INT NOT NULL,
    PRIMARY KEY (dept_id)
);

CREATE TABLE doctor (
    doctor_id INT,
    doctor_name VARCHAR(60) NOT NULL,
    specialty VARCHAR(50) NOT NULL,
    doctor_phone VARCHAR(15) NOT NULL UNIQUE,
    salary DECIMAL(10,2) CHECK (salary > 0),
    dept_id INT NOT NULL,
    senior_id INT,
    PRIMARY KEY (doctor_id),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    FOREIGN KEY (senior_id) REFERENCES doctor(doctor_id)
);

CREATE TABLE patient (
    patient_id INT,
    patient_name VARCHAR(60) NOT NULL,
    dob DATE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M','F','O')),
    patient_phone VARCHAR(15),
    city VARCHAR(40) DEFAULT 'Unknown',
    blood_group VARCHAR(3),
    PRIMARY KEY (patient_id)
);

CREATE TABLE appointment (
    appt_id INT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appt_date DATE NOT NULL,
    appt_time TIME NOT NULL,
    appt_status VARCHAR(15) NOT NULL DEFAULT 'Scheduled',
    PRIMARY KEY (appt_id),
    UNIQUE (doctor_id, appt_date, appt_time),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

CREATE TABLE medicine (
    medicine_id INT,
    medicine_name VARCHAR(60) NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (medicine_id)
);

CREATE TABLE prescription (
    appt_id INT,
    medicine_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (appt_id, medicine_id),
    FOREIGN KEY (appt_id) REFERENCES appointment(appt_id),
    FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id)
);

CREATE TABLE room_type (
    room_type VARCHAR(20) CHECK (room_type IN ('General','Private','ICU')),
    charge_per_day DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (room_type)
);

CREATE TABLE room (
    room_no INT,
    room_type VARCHAR(20) NOT NULL,
    room_status VARCHAR(10) NOT NULL DEFAULT 'Free',
    PRIMARY KEY (room_no),
    FOREIGN KEY (room_type) REFERENCES room_type(room_type)
);

CREATE TABLE admission (
    admission_id INT,
    patient_id INT NOT NULL,
    room_no INT NOT NULL,
    admit_date DATE NOT NULL,
    discharge_date DATE,
    PRIMARY KEY (admission_id),
    CHECK (discharge_date IS NULL OR discharge_date >= admit_date),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (room_no) REFERENCES room(room_no)
);

CREATE TABLE bill (
    bill_id INT,
    patient_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    bill_date DATE NOT NULL,
    paid BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (bill_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

CREATE TABLE key_link (
    appt_id INT,
    medicine_id INT,
    admission_id INT,
    bill_id INT,
    PRIMARY KEY (appt_id, medicine_id, admission_id, bill_id),
    FOREIGN KEY (appt_id, medicine_id) REFERENCES prescription(appt_id, medicine_id),
    FOREIGN KEY (admission_id) REFERENCES admission(admission_id),
    FOREIGN KEY (bill_id) REFERENCES bill(bill_id)
);
