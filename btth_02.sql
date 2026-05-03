CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary > 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT NULL,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee > 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Nam', 'Nữ', 'Khác') NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,2) NULL CHECK (score BETWEEN 0 AND 10),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) 
VALUES
('Nguyễn Văn A', 15000000),
('Trần Thị B', 16000000),
('Lê Văn C', 17000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) 
VALUES
('IT Cơ bản', 1, 3, 2500000),
('Lập trình Python', 1, 4, 3000000),
('Quản trị mạng', 2, 3, 2800000),
('Thiết kế Web', 2, 4, 3200000),
('Phân tích dữ liệu', 3, 3, 3500000),
('Kỹ năng mềm', NULL, 2, 2000000); 


INSERT INTO students (full_name, date_of_birth, gender) 
VALUES
('Phạm Minh Đức', '2003-05-12', 'Nam'),
('Nguyễn Thị Hoa', '2004-03-22', 'Nữ'),
('Lê Văn Nam', '2003-09-10', 'Nam'),
('Trần Thị Hương', '2004-01-15', 'Nữ'),
('Đặng Quốc Anh', '2003-07-30', 'Nam'),
('Vũ Thị Mai', '2004-11-05', 'Nữ'),
('Ngô Văn Dũng', '2003-02-18', 'Nam'),
('Hoàng Thị Lan', '2004-08-25', 'Nữ'),
('Phan Văn Tuấn', '2003-12-09', 'Nam'),
('Bùi Thị Hạnh', '2004-04-14', 'Nữ');


INSERT INTO enrollments (student_id, course_id, date, score) 
VALUES
(1, 1, '2026-04-01', 8.5),
(2, 1, '2026-04-01', 7.0),
(3, 2, '2026-04-02', 9.0),
(4, 2, '2026-04-02', 8.0),
(5, 3, '2026-04-03', 6.5),
(6, 3, '2026-04-03', 7.5),
(7, 4, '2026-04-04', 8.0),
(8, 4, '2026-04-04', 9.0),
(9, 5, '2026-04-05', 7.0),
(10, 5, '2026-04-05', 8.5),
(1, 6, '2026-04-06', NULL),
(2, 6, '2026-04-06', NULL),
(3, 1, '2026-04-07', 9.0),
(4, 2, '2026-04-07', 8.5),
(5, 3, '2026-04-07', 7.0);


UPDATE teachers
SET salary = salary * 1.10
WHERE id IN (
    SELECT DISTINCT teacher_id
    FROM courses
    WHERE course_name LIKE '%IT%'
);

SELECT 
    c.id AS course_id,
    c.course_name,
    t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;


SELECT 
    id AS student_id,
    full_name,
    date_of_birth,
    gender
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT 
    s.id AS student_id,
    s.full_name AS student_name,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Thiết kế Web'
ORDER BY e.score DESC;

SELECT 
    s.full_name AS student_name,
    c.course_name,
    t.full_name AS teacher_name
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;

SELECT 
    t.full_name AS ten_giang_vien,
    COUNT(c.id) AS so_luong_khoa_hoc
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.full_name;


SELECT 
    c.course_name AS ten_khoa_hoc,
    COUNT(e.student_id) * c.tuition_fee AS tong_doanh_thu
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.course_name, c.tuition_fee;

SELECT 
    s.full_name AS ten_sinh_vien,
    COUNT(e.course_id) AS so_luong_khoa_hoc
FROM enrollments e
JOIN students s ON e.student_id = s.id
WHERE YEAR(e.date) = 2026 AND MONTH(e.date) = 4
GROUP BY s.full_name
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name AS ten_khoa_hoc,
    AVG(e.score) AS diem_trung_binh
FROM courses c
JOIN enrollments e ON c.id = e.course_id
WHERE e.score IS NOT NULL
GROUP BY c.course_name
HAVING AVG(e.score) < 5.0;


SELECT 
    id AS ma_sinh_vien,
    full_name AS ten_sinh_vien,
    date_of_birth AS ngay_sinh
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth 
    FROM students 
    WHERE id = 1
);


SELECT 
    s.full_name AS ten_sinh_vien,
    s.id AS ma_sinh_vien,
    e.score AS diem
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);


SELECT 
    s.id AS ma_sinh_vien,
    s.full_name AS ten_sinh_vien
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.student_id IS NULL;


DELETE FROM enrollments
WHERE course_id = (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';



