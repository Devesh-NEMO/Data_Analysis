CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY, -- value cannot be NULL and it must be unique
    department_name VARCHAR(50) NOT NULL
); 

INSERT INTO departments (department_name) 
VALUES
('Sales'),
('Support'),
('Warehouse');

INSERT INTO departments (department_id, department_name) 
VALUES
(4,'Tech');

SELECT * FROM departments;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY, -- cannot be null it is unique
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    bio TEXT,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active'
                    CHECK (
                        employee_status IN ('active', 'on_leave', 'terminated')
                    ), -- active, on_leave, terminated
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)
);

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
    department_id,
    manager_id
)
VALUES
-- Management
('Aarav', 'Sharma', 'aarav.sharma@company.com', '9876543210',
 'Leads the sales department and manages key client relationships.',
 'Sales Manager', 85000, TRUE, '2021-03-15', '2026-12-04 09:15:00',
 'active', 1, NULL),

('Neha', 'Verma', 'neha.verma@company.com', '9876543211',
 'Manages technical operations and software development.',
 'Engineering Manager', 95000, TRUE, '2020-07-20', '2026-12-04 09:30:00',
 'active', 4, NULL),

('Rohan', 'Mehta', 'rohan.mehta@company.com', '9876543212',
 'Oversees customer support operations.',
 'Support Manager', 78000, TRUE, '2022-01-10', '2026-12-03 17:45:00',
 'active', 2, NULL),

-- Sales Team
('Ishita', 'Kapoor', 'ishita.kapoor@company.com', '9876543213',
 'Handles business development and customer accounts.',
 'Sales Executive', 42000, TRUE, '2023-04-12', '2026-12-04 10:00:00',
 'active', 1, 1),

('Kabir', 'Malhotra', 'kabir.malhotra@company.com', '9876543214',
 'Works on lead generation and sales reporting.',
 'Sales Analyst', 48000, TRUE, '2023-08-21', '2026-12-04 10:20:00',
 'active', 1, 1),

('Ananya', 'Gupta', 'ananya.gupta@company.com', '9876543215',
 'Manages customer accounts and sales follow-ups.',
 'Account Executive', 45000, TRUE, '2024-02-05', '2026-12-03 16:30:00',
 'active', 1, 1),

-- Tech Team
('Vihaan', 'Reddy', 'vihaan.reddy@company.com', '9876543216',
 'Develops and maintains backend applications.',
 'Backend Developer', 72000, TRUE, '2022-11-14', '2026-12-04 11:00:00',
 'active', 4, 2),

('Diya', 'Nair', 'diya.nair@company.com', '9876543217',
 'Designs and maintains frontend applications.',
 'Frontend Developer', 68000, TRUE, '2023-06-19', '2026-12-04 09:45:00',
 'active', 4, 2),

('Arjun', 'Iyer', 'arjun.iyer@company.com', '9876543218',
 'Tests software and reports application defects.',
 'QA Engineer', 55000, TRUE, '2024-01-08', '2026-12-02 15:10:00',
 'on_leave', 4, 2),

-- Support Team
('Meera', 'Joshi', 'meera.joshi@company.com', '9876543219',
 'Resolves customer queries and support tickets.',
 'Support Executive', 38000, TRUE, '2023-09-11', '2026-12-04 08:50:00',
 'active', 2, 3),

('Aditya', 'Singh', 'aditya.singh@company.com', '9876543220',
 'Handles customer complaints and escalations.',
 'Customer Support Specialist', 40000, TRUE, '2024-05-06', '2026-12-03 18:00:00',
 'active', 2, 3),

-- Warehouse
('Saanvi', 'Patel', 'saanvi.patel@company.com', '9876543221',
 'Coordinates inventory and warehouse operations.',
 'Warehouse Coordinator', 36000, FALSE, '2022-09-26', NULL,
 'terminated', 3, NULL);

SELECT * FROM employees;