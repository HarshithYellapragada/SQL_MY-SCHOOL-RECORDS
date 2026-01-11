CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    class VARCHAR(50),
    fee INT,
    admit_time DATETIME,
    subject_id INT
);

CREATE TABLE subjects (
    subject_id INT PRIMARY KEY,
    topic VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE admit (
    admit_id INT PRIMARY KEY,
    student_id INT
);

INSERT INTO student VALUES
(1, 'Amit', 'science', 70, '2023-01-10 09:15:00', 101),
(2, 'Ravi', 'social', 95, '2022-03-12 10:30:00', 102),
(3, 'Sita', 'maths', 80, '2021-07-20 11:00:00', 103),
(4, 'John', 'english', 95, '2023-02-18 09:45:00', 104),
(5, 'Neha', 'telugu', 98, '2020-05-25 08:50:00', NULL);

INSERT INTO subjects VALUES
(101, 'I', 'Ongole'),
(102, 'II', 'Ongole'),
(103, 'III', 'Ongole'),
(104, 'IV', 'Ongole');

INSERT INTO admit VALUES
(1, 1),
(2, 2),
(3, 4),
(4, 6);

SELECT student_name,
       admit_time,
       TIME(admit_time) AS admit_time_only,
       HOUR(admit_time) AS admit_hour
FROM student;

SELECT student_name, class, fee,
ROW_NUMBER() OVER (ORDER BY fee DESC) AS row_num
FROM student;

SELECT student_name, class, fee,
RANK() OVER (ORDER BY fee DESC) AS rank_fee
FROM student;

SELECT student_name, class, fee,
DENSE_RANK() OVER (ORDER BY fee DESC) AS dense_rank_fee
FROM student;

SELECT student_name, class, fee,
ROW_NUMBER() OVER (PARTITION BY class ORDER BY fee DESC) AS class_row_num
FROM student;

SELECT student_name, class, fee,
FIRST_VALUE(student_name)
OVER (PARTITION BY class ORDER BY fee DESC) AS highest_fee_student
FROM student;

SELECT student_name, fee,
PERCENT_RANK() OVER (ORDER BY fee) AS percent_rank_fee
FROM student;

SELECT s.student_name, sub.topic
FROM student s
INNER JOIN subjects sub
ON s.subject_id = sub.subject_id;

SELECT s.student_name, sub.topic
FROM student s
LEFT JOIN subjects sub
ON s.subject_id = sub.subject_id;

SELECT s.student_name, a.admit_id
FROM student s
RIGHT JOIN admit a
ON s.student_id = a.student_id;

SELECT s.student_name, a.admit_id
FROM student s
CROSS JOIN admit a;

SELECT s.student_name, a.admit_id
FROM student s
LEFT JOIN admit a
ON s.student_id = a.student_id

UNION

SELECT s.student_name, a.admit_id
FROM student s
RIGHT JOIN admit a
ON s.student_id = a.student_id;
