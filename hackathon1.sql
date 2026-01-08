-- Hồ Khánh Linh_CNTT5_008 --
DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;
USE company_db;

DROP TABLE IF EXISTS Assignment;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Project;
DROP TABLE IF EXISTS Department;

-- PHẦN 1: TẠO CSDL & BẢNG (CÂU 1)
CREATE TABLE Department (
    department_id VARCHAR(10) NOT NULL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Employee (
    employee_id VARCHAR(10) NOT NULL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id VARCHAR(10) NOT NULL,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Project (
    project_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget DECIMAL(15,2) NOT NULL,
    status VARCHAR(50)  NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Assignment (
    assignment_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    employee_id VARCHAR(10)  NOT NULL,
    project_id INT          NOT NULL,
    role VARCHAR(50)  NOT NULL,
    bonus_amount DECIMAL(10,2) NULL,
    CONSTRAINT fk_assignment_employee
        FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_assignment_project
        FOREIGN KEY (project_id) REFERENCES Project(project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- CÂU 2: CHÈN DỮ LIỆU MẪU --
INSERT INTO Department (department_id, department_name, location) VALUES
('D001','Information Technology','Floor 4, Building A'),
('D002','Human Resources','Floor 2, Building B'),
('D003','Finance & Accounting','Floor 3, Building A'),
('D004''Marketing & Sales','Floor 5, Building C'),
('D005', 'Research & Development','Floor 6, Building D');

INSERT INTO Employee (employee_id, full_name, email, phone_number, hire_date, department_id) VALUES
('E001','Nguyen Minh Anh','anh.nm@company.com','0912345678','2022-01-15','D001'),
('E002','Tran Thi Thanh','thanh.tt@company.com','0923456789','2021-05-20','D002'),
('E003','Pham Hoang Nam','nam.ph@company.com','0934567890','2023-03-10','D001'),
('E004','Le Thu Thao','thao.lt@company.com','0945678901','2020-11-25','D003'),
('E005','Vu Duc Cuong','cuong.vd@company.com','0956789012','2024-02-01','D005');

INSERT INTO Project (project_id, project_name, budget, status) VALUES
(1,'ERP System Upgrade',500000.00,'Active'),
(2,'Mobile App Launch',250000.00,'Pending'),
(3,'Annual Financial Audit',100000.00,'Completed'),
(4,'Market Expansion Asia',800000.00,'Active'),
(5,'AI Research Pilot',150000.00,'Pending');

INSERT INTO Assignment (assignment_id, employee_id, project_id, role, bonus_amount) VALUES
(1,'E001',1,'Manager',2000.00),
(2,'E003',1,'Developer',1700.00),
(3,'E002',4,'Developer',1500.00),
(4,'E004',3,'Tester',1200.00),
(5,'E005',5,'Tester',1000.00);

-- CÂU 3: Thay đổi địa chỉ (location) của phòng ban có mã department_id = 'D003' thành "Landmark Tower, HCM City".
UPDATE Department
SET location = 'Landmark Tower, HCM City'
WHERE department_id = 'D003';

-- CÂU 4: Dự án có mã project_id = 1 được phê duyệt tăng ngân sách. Hãy cập nhật budget tăng thêm 20% và chuyển trạng thái status thành 'Active'.
UPDATE Project
SET budget = budget * 1.20,

status = 'Active'
WHERE project_id = 1;

-- CÂU 5:Xóa tất cả các bản ghi trong bảng assignment của những nhân viên có mức phụ cấp (bonus_amount) nhỏ hơn 1200 và thuộc các dự án đã có trạng thái status là 'Completed'.
DELETE a
FROM Assignment a
JOIN Project p ON p.project_id = a.project_id
WHERE a.bonus_amount < 1200
AND p.status = 'Completed';

-- PHẦN 2: TRUY VẤN CƠ BẢN 

-- CÂU 6: Liệt kê project_id, project_name của các dự án có ngân sách (budget) lớn hơn 300,000 và đang ở trạng thái 'Active'.
SELECT project_id, project_name
FROM Project
WHERE budget > 300000
AND status = 'Active';

-- CÂU 7: Lấy thông tin full_name, email, phone_number của các nhân viên mà trong họ tên có chứa từ khóa 'Anh'
SELECT full_name, email, phone_number
FROM Employee
WHERE full_name LIKE '%Anh%';

-- CÂU 8: Hiển thị employee_id, full_name, hire_date. Kết quả được sắp xếp theo ngày vào làm (hire_date) giảm dần (người mới vào làm nhất hiện lên đầu).
SELECT employee_id, full_name, hire_date
FROM Employee
ORDER BY hire_date DESC;

-- CÂU 9: Lấy thông tin 3 nhân viên đầu tiên có ngày vào làm sớm nhất trong công ty.
SELECT employee_id, full_name, hire_date
FROM Employee
ORDER BY hire_date ASC
LIMIT 3;

-- CÂU 10: Hiển thị mã và tên nhân viên, bỏ qua 2 bản ghi đầu tiên và lấy 2 bản ghi tiếp theo (thực hiện phân trang dữ liệu).
SELECT employee_id, full_name
FROM Employee
ORDER BY employee_id
LIMIT 2 OFFSET 2;
