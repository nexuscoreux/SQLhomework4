DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50)    NOT NULL,
    last_name     VARCHAR(50)    NOT NULL,
    department    VARCHAR(50)    NOT NULL,
    job_title     VARCHAR(100)   NOT NULL,
    salary        DECIMAL(10,2)  NOT NULL,
    hire_date     DATE           NOT NULL
);

-- Insert all employee records
INSERT INTO employees (employee_id, first_name, last_name, department, job_title, salary, hire_date) VALUES
(1,  'Alice',  'Morgan',  'Engineering', 'Senior Engineer',   105000.00, '2019-03-12'),
(2,  'Ben',    'Torres',  'Engineering', 'Engineer',           88000.00, '2021-07-01'),
(3,  'Clara',  'Yuen',    'Engineering', 'Junior Engineer',    68000.00, '2023-01-15'),
(4,  'David',  'Park',    'HR',          'HR Manager',         78000.00, '2018-09-04'),
(5,  'Ella',   'Fischer', 'HR',          'HR Coordinator',     52000.00, '2022-06-20'),
(6,  'Frank',  'Osei',    'Marketing',   'Marketing Lead',     82000.00, '2020-11-30'),
(7,  'Grace',  'Liu',     'Marketing',   'Content Strategist', 63000.00, '2022-02-14'),
(8,  'Hiro',   'Tanaka',  'Marketing',   'SEO Analyst',        58000.00, '2023-05-09'),
(9,  'Ines',   'Costa',   'Finance',     'Finance Manager',    95000.00, '2017-08-22'),
(10, 'James',  'White',   'Finance',     'Accountant',         71000.00, '2021-03-03'),
(11, 'Karen',  'Nwosu',   'Finance',     'Financial Analyst',  67000.00, '2022-10-18'),
(12, 'Leo',    'Reyes',   'IT',          'IT Director',        98000.00, '2016-05-07'),
(13, 'Maya',   'Singh',   'IT',          'Systems Admin',      73000.00, '2020-08-14'),
(14, 'Noah',   'Becker',  'IT',          'Help Desk',          48000.00, '2023-09-01'),
(15, 'Olivia', 'Grant',   'IT',          'Network Engineer',   83000.00, '2019-12-10');

SELECT
    employee_id,
    first_name || ' ' || last_name  AS full_name,
    department,
    job_title,
    salary,
    hire_date,
    ROUND((julianday('now') - julianday(hire_date)) / 365.25, 1) AS years_employed
FROM employees
WHERE
    salary > 60000
    AND hire_date < '2023-01-01'
ORDER BY
    department   ASC,
    salary       DESC;