CREATE TABLE departments(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (department_name)
VALUES
('Sales'),
('Support'),
('Warehouse'),
('Engineering');

CREATE TABLE employees(
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    bio TEXT,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK (salary>0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active', --active, terminated,leave
                    CHECK (
                        employee_status IN ('active','on_leave', 'terminated')
                    ),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT REFERENCES departments(department_id)
    --manager_id INT REFERENCES employees(employee_id)
);

-- INSERT INTO employees
-- (first_name, last_name, email, department_id, job_title, salary, manager_id, hire_date)
-- VALUES
-- ('Priya', 'Nair', 'priya.nair@techbazaar.com', 1, 'Sales Representative', 62000, NULL, '2020-06-15'),
-- ('Fake', 'Robert', 'robert.chen@techbazaar.com', 1, 'Rep', 50000, NULL, '2024-01-01'),
-- ('Marcus', 'Webb', 'marcus.webb@techbazaar.com', 1, 'Sales Representative', 58000, NULL, '2021-09-01'),
-- ('Elena', 'Garcia', 'elena.garcia@techbazaar.com', 1, 'Senior Sales Rep', 68000, NULL, '2019-11-20'),
-- ('James', 'Okafor', 'james.okafor@techbazaar.com', 2, 'Support Lead', 72000, NULL, '2018-05-10'),
-- ('Lily', 'Zhang', 'lily.zhang@techbazaar.com', 2, 'Support Agent', 48000, NULL, '2022-02-14'),
-- ('Diego', 'Fernandez', 'diego.fernandez@techbazaar.com', 2, 'Support Agent', 46000, NULL, '2023-01-09'),
-- ('Sara', 'Osei', 'sara.osei@techbazaar.com', 3, 'Warehouse Lead', 55000, NULL, '2020-08-23');


INSERT INTO employees (
    first_name,
    last_name,
    email,
    phone,
    bio,
    job_title,
    salary,
    is_active,
    hire_date,
    last_login,
    employee_status,
    department_id
)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@techbazaar.com',
 '9876543210', 'Experienced backend developer',
 'Backend Developer', 75000, TRUE,
 '2022-03-15', '2026-12-10 09:30:00', 'active', 1),

('Priya', 'Verma', 'priya.verma@techbazaar.com',
 '9876543211', 'Frontend specialist',
 'Frontend Developer', 65000, TRUE,
 '2023-01-10', '2026-12-10 10:15:00', 'active', 4),

('Amit', 'Kumar', 'amit.kumar@techbazaar.com',
 '9876543212', 'Manages sales operations',
 'Sales Manager', 90000, TRUE,
 '2021-06-20', '2026-12-09 17:45:00', 'active', 1),

('Sneha', 'Gupta', 'sneha.gupta@techbazaar.com',
 '9876543213', 'Customer support specialist',
 'Support Executive', 40000, TRUE,
 '2024-02-12', '2026-12-10 08:45:00', 'active', 2),

('Vikas', 'Singh', 'vikas.singh@techbazaar.com',
 '9876543214', 'Warehouse supervisor',
 'Warehouse Manager', 55000, TRUE,
 '2022-08-01', '2026-12-08 15:30:00', 'active', 3),

('Neha', 'Agarwal', 'neha.agarwal@techbazaar.com',
 '9876543215', 'Database administrator',
 'Database Administrator', 85000, TRUE,
 '2021-11-05', '2026-12-10 11:00:00', 'active', 4),

('Rohit', 'Mehta', 'rohit.mehta@techbazaar.com',
 '9876543216', 'Junior software engineer',
 'Software Engineer', 45000, TRUE,
 '2025-04-15', '2026-12-10 09:00:00', 'active', 4),

('Anjali', 'Reddy', 'anjali.reddy@techbazaar.com',
 '9876543217', 'Currently on medical leave',
 'HR Executive', 50000, FALSE,
 '2023-07-19', '2026-11-20 12:00:00', 'on_leave', 2),

('Karan', 'Malhotra', 'karan.malhotra@techbazaar.com',
 '9876543218', 'Digital marketing specialist',
 'Marketing Executive', 48000, TRUE,
 '2024-05-10', '2026-12-09 14:20:00', 'active', 1),

('Pooja', 'Nair', 'pooja.nair@techbazaar.com',
 '9876543219', 'Financial reporting analyst',
 'Finance Analyst', 70000, TRUE,
 '2022-12-01', '2026-12-10 10:30:00', 'active', 2),

('Arjun', 'Patel', 'arjun.patel@techbazaar.com',
 '9876543220', 'Former backend engineer',
 'Backend Developer', 60000, FALSE,
 '2020-03-10', '2025-06-15 16:00:00', 'terminated', 4),

('Meera', 'Joshi', 'meera.joshi@techbazaar.com',
 '9876543221', 'Data analyst',
 'Data Analyst', 72000, TRUE,
 '2023-09-11', '2026-12-10 11:15:00', 'active', 4),

('Sahil', 'Khan', 'sahil.khan@techbazaar.com',
 '9876543222', 'Customer relationship executive',
 'Support Executive', 42000, TRUE,
 '2025-01-20', '2026-12-09 13:45:00', 'active', 2),

('Divya', 'Mishra', 'divya.mishra@techbazaar.com',
 '9876543223', 'Inventory management specialist',
 'Inventory Executive', 46000, TRUE,
 '2024-10-05', '2026-12-10 08:30:00', 'active', 3),

('Varun', 'Das', 'varun.das@techbazaar.com',
 '9876543224', 'Senior software architect',
 'Software Architect', 120000, TRUE,
 '2019-02-14', '2026-12-10 12:00:00', 'active', 4);

SELECT * FROM employees;
SELECT * FROM departments;
SELECT COUNT(*) FROM employees;
SELECT current_database(), current_schema();