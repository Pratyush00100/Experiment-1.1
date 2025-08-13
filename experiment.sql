CREATE TABLE School_Departments (
    sch_dept_id INT PRIMARY KEY,
    sch_dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE Subjects (
    subj_id INT PRIMARY KEY,
    subj_name VARCHAR(100) NOT NULL,
    sch_dept_id INT,
    FOREIGN KEY (sch_dept_id) REFERENCES School_Departments(sch_dept_id)
);
-- 5 departments
INSERT INTO School_Departments (sch_dept_id, sch_dept_name) VALUES
(1, 'Science'),
(2, 'Arts'),
(3, 'Commerce'),
(4, 'Sports'),
(5, 'Music');

-- 10 subjects
INSERT INTO Subjects (subj_id, subj_name, sch_dept_id) VALUES
(101, 'Physics', 1),
(102, 'Chemistry', 1),
(103, 'Biology', 1),
(201, 'History', 2),
(202, 'Political Science', 2),
(301, 'Accounting', 3),
(302, 'Business Studies', 3),
(303, 'Economics', 3),
(401, 'Physical Education', 4),
(501, 'Guitar Basics', 5);

SELECT sch_dept_name
FROM School_Departments
WHERE sch_dept_id IN (
    SELECT sch_dept_id
    FROM Subjects
    GROUP BY sch_dept_id
    HAVING COUNT(subj_id) > 2
);

CREATE USER 'viewer_user'@'localhost' IDENTIFIED BY 'password123';
GRANT SELECT ON Subjects TO 'viewer_user'@'localhost';
