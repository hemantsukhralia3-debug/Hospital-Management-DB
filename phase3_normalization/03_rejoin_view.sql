-- View joining all tables back together
USE hospital_nf;

CREATE VIEW rejoined AS
SELECT dp.dept_id, dp.dept_name, dp.floor_no, d.doctor_id, d.doctor_name, d.specialty, d.doctor_phone, d.salary, d.senior_id, p.patient_id, p.patient_name, p.dob, p.gender, p.patient_phone, p.city, p.blood_group, a.appt_id, a.appt_date, a.appt_time, a.appt_status, m.medicine_id, m.medicine_name, m.unit_price, pr.quantity, r.room_no, r.room_type, rt.charge_per_day, r.room_status, ad.admission_id, ad.admit_date, ad.discharge_date, b.bill_id, b.amount, b.bill_date, b.paid
FROM key_link k
JOIN prescription pr ON k.appt_id = pr.appt_id AND k.medicine_id = pr.medicine_id
JOIN medicine m ON pr.medicine_id = m.medicine_id
JOIN appointment a ON pr.appt_id = a.appt_id
JOIN doctor d ON a.doctor_id = d.doctor_id
JOIN department dp ON d.dept_id = dp.dept_id
JOIN patient p ON a.patient_id = p.patient_id
JOIN admission ad ON k.admission_id = ad.admission_id
JOIN room r ON ad.room_no = r.room_no
JOIN room_type rt ON r.room_type = rt.room_type
JOIN bill b ON k.bill_id = b.bill_id;
