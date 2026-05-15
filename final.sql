CREATE DATABASE thi_ket_thuc_mon;

USE thi_ket_thuc_mon;

-- Bảng bệnh nhân
CREATE TABLE patients (
	patient_id INT PRIMARY KEY,
    full_name VARCHAR(30) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    gender ENUM('Male', 'Female') NOT NULL,
    date_of_birth DATE
);

-- Bảng bác sĩ
CREATE TABLE doctors (
	doctor_id INT PRIMARY KEY,
    full_name VARCHAR(30) NOT NULL,
    specialty VARCHAR(30) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    rating DECIMAL(2, 1) CHECK(rating BETWEEN 0.0 AND 5.0)
);

-- Bảng phiếu hẹn khám
CREATE TABLE appointments (
	appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_time DATETIME NOT NULL,
    fee DECIMAL(10, 2) CHECK(fee > 0),
    status VARCHAR(20) CHECK(status IN ('Booked', 'Completed', 'Cancelled')),
    
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Bảng hồ sơ khám bệnh
CREATE TABLE medical_records (
	record_id INT PRIMARY KEY,
    appointment_id INT,
    symptoms VARCHAR(50) NOT NULL,
    diagnosis VARCHAR(50) NOT NULL,
    prescription TEXT NOT NULL,
    record_date DATETIME DEFAULT (current_timestamp()),
    
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- Bảng nhật kí
CREATE TABLE visit_log (
	log_id INT PRIMARY KEY,
    record_id INT,
    doctor_id INT,
    log_time DATETIME NOT NULL,
    note TEXT NOT NULL,
    
    FOREIGN KEY (record_id) REFERENCES medical_records(record_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Câu 1 – INSERT

INSERT INTO patients VALUES
(1, 'Nguyen Thi Lan', '0901234567', 'Female', '1999-03-12'),
(2, 'Tran Van Minh', '0902345678', 'Male', '1996-11-25'),
(3, 'Le Hoai Phuong', '0913456789', 'Female', '2001-07-08'),
(4, 'Pham Duc Anh', '0984567890', 'Male', '1998-01-19'),
(5, 'Hoang Ngoc Mai', '0975678901', 'Female', '2000-09-30');

INSERT INTO doctors VALUES
(1, 'BS. Nguyen Van Hai', 'Noi', '0931112223', 4.8),
(2, 'BS. Tran Thu Ha', 'Nhi', '0932223334', 5),
(3, 'BS. Le Quoc Tuan', 'Ngoai', '0933334445', 4.6),
(4, 'BS. Pham Minh Chau', 'Da lieu', '0934445556', 4.9),
(5, 'BS. Hoang Gia Bao', 'Tim mach', '0935556667', 4.7);

INSERT INTO appointments VALUES
(7001, 1, 1, '2024-05-20 8:00:00', 200000, 'Booked'),
(7002, 2, 2, '2024-05-20 9:30:00', 250000, 'Completed'),
(7003, 3, 3, '2024-05-20 10:15:00', 300000, 'Booked'),
(7004, 4, 5, '2024-05-21 7:00:00', 350000, 'Completed'),
(7005, 5, 4, '2024-05-21 8:45:00', 220000, 'Cancelled');

INSERT INTO medical_records VALUES
(8001, 7002, 'Sốt cao, ho', 'Viêm họng', 'Paracetamol + siro ho', '2024-05-20 10:00:00'),
(8002, 7004, 'Đau ngực nhẹ', 'Theo dõi tim mạch', 'Vitamin + tái khám', '2024-05-21 8:00:00'),
(8003, 7001, 'Đau bụng', 'Rối loạn tiêu hóa', 'Men tiêu hóa', '2024-05-20 9:00:00'),
(8004, 7003, 'Đau vai gáy', 'Căng cơ', 'Giảm đau + nghỉ ngơi', '2024-05-20 11:00:00'),
(8005, 7005, 'Ngứa da', 'Dị ứng', 'Thuốc bôi ngoài da', '2024-05-21 9:00:00');

INSERT INTO visit_log VALUES
(1, 8003, 1, '2024-05-20 9:05:00', 'Đã khám lần đầu'),
(2, 8001, 2, '2024-05-20 10:05:00', 'Hoàn tất khám'),
(3, 8004, 3, '2024-05-20 11:10:00', 'Tư vấn vật lý trị liệu'),
(4, 8002, 5, '2024-05-21 8:10:00', 'Hướng dẫn tái khám'),
(5, 8005, 4, '2024-05-21 9:05:00', 'Bệnh nhân hủy hẹn');

-- Câu 2 – UPDATE & DELETE

-- Viết câu lệnh tăng 10% phí khám cho các phiếu hẹn thỏa mãn đồng thời:
-- Có trạng thái Completed
-- Thuộc bệnh nhân có năm sinh < 2000
UPDATE appointments
SET fee = fee * 1.1
WHERE status = 'Completed' AND patient_id(date_of_birth) < '2000-01-01';

-- Viết câu lệnh xóa các bản ghi trong visit_log thỏa mãn:
-- Có log_time trước ngày 20/05/2024
DELETE FROM visit_log
WHERE log_time < '2024-05-20';


-- PHẦN 3: TRUY VẤN CƠ BẢN

-- Câu 1 (5 điểm): Liệt kê các thông tin bác sĩ gồm full_name, specialty và 
-- rating của những bác sĩ có rating lớn hơn 4.7 hoặc thuộc chuyên khoa “Nhi”.
SELECT full_name, specialty, rating
FROM doctors
WHERE rating > 4.7 OR specialty = 'Nhi';

-- Câu 2 (5 điểm): Liệt kê các thông tin bệnh nhân gồm full_name và phone_number 
-- của những bệnh nhân có ngày sinh trong khoảng từ 1998-01-01 đến 2001-12-31 
-- và số điện thoại bắt đầu bằng “090”.
SELECT full_name, phone_number
FROM patients
WHERE (date_of_birth BETWEEN '1998-01-01' AND '2001-12-31') AND phone_number LIKE '090%';

-- Câu 3 (5 điểm): Liệt kê các phiếu hẹn gồm appointment_id, appointment_time và fee, 
-- trong đó danh sách được sắp xếp theo fee giảm dần và chỉ hiển thị 2 phiếu ở trang thứ hai.
SELECT appointment_id, appointment_time, fee
FROM appointments
ORDER BY fee DESC
LIMIT 2
OFFSET 2;

-- PHẦN 4: TRUY VẤN NÂNG CAO

-- Câu 1 (5 điểm): Liệt kê các thông tin khám gồm họ 
-- tên bệnh nhân, họ tên bác sĩ, chuyên khoa, phí khám và thời điểm hẹn khám, 
-- với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
SELECT p.full_name, d.full_name, d.specialty, a.fee, a.appointment_time
FROM patients p
INNER JOIN appointments a
ON p.patient_id = a.patient_id
INNER JOIN doctors d
ON d.doctor_id = a.doctor_id;

-- Câu 2 (5 điểm): Liệt kê các thông tin bác sĩ gồm họ tên bác sĩ 
-- và tổng phí khám mà bác sĩ đó đã thực hiện (chỉ tính phiếu Completed), 
-- chỉ hiển thị những bác sĩ có tổng phí lớn hơn 500.000.
SELECT d.full_name, a.fee
FROM doctors d
INNER JOIN appointments a 
ON d.doctor_id = a.doctor_id
WHERE status = 'Completed'
GROUP BY d.full_name, a.fee
HAVING fee > 500.000;

-- Câu 3 (5 điểm): Liệt kê các thông tin bác sĩ gồm doctor_id, full_name 
-- và rating của những bác sĩ có điểm đánh giá cao nhất.
SELECT doctor_id, full_name, rating
FROM doctors
ORDER BY rating DESC
LIMIT 1;

-- PHẦN 5: INDEX & VIEW


-- Câu 1 (5 điểm): Tạo một chỉ mục trên bảng appointments dựa trên hai 
-- thông tin là trạng thái hẹn khám và phí khám nhằm phục vụ việc tối ưu truy vấn
CREATE INDEX idx_apm
ON appointments(status, fee);

-- Câu 2 (5 điểm): Tạo một khung nhìn dữ liệu hiển thị họ tên bác sĩ, tổng số phiếu hẹn 
-- mà bác sĩ đã nhận và tổng doanh thu phí khám mà bác sĩ đó mang lại, trong đó không tính các phiếu bị hủy.
CREATE VIEW view_doctor AS
SELECT d.full_name, COUNT(a.appointment_id) AS total_appointments, SUM(a.fee) AS total_money
FROM doctors d
INNER JOIN appointments a
ON d.doctor_id = a.doctor_id
WHERE status <> 'Cancelled'
GROUP BY d.full_name;

SELECT * FROM view_doctor;