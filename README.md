# 💼 Employee Payroll Management System

A **MySQL-based relational database project** that simulates a complete Employee Payroll Management System. It covers employee records, department management, attendance tracking, allowances, deductions, and automated payroll generation — all structured using normalized relational tables with foreign key constraints.

---

## 📁 Project Files

| File | Description |
|------|-------------|
| `Employee_Payroll_Project.sql` | Full MySQL dump — table structure + inserted data |

---

## 🗄️ Database Overview

**Database Name:** `employee_payroll_system`
**Total Employees:** 20
**Payroll Period:** January 2026
**Tool Used:** MySQL 8.0

---

## 🧱 Database Schema

The system consists of **6 relational tables:**

```
department
    └── employee
            ├── allowance
            ├── deduction
            ├── attendance
            └── payroll
```

---

## 📋 Table Details

### 1. `department`
Stores department master data.

| Column | Type | Description |
|--------|------|-------------|
| `department_id` | VARCHAR(5) | Primary Key |
| `department_name` | VARCHAR(50) | Department name |
| `active` | TINYINT | Active status |
| `created_at` | TIMESTAMP | Creation timestamp |

**Departments:** HR, IT, Finance, Sales, Marketing, Operations

---

### 2. `employee`
Stores core employee information.

| Column | Type | Description |
|--------|------|-------------|
| `employee_id` | VARCHAR(5) | Primary Key |
| `employee_name` | VARCHAR(100) | Full name |
| `department_id` | VARCHAR(5) | FK → department |
| `designation` | VARCHAR(50) | Job title |
| `base_salary` | DECIMAL(10,2) | Monthly base salary |
| `hire_date` | DATE | Date of joining |
| `active` | TINYINT | Active status |

**Salary Range:** ₹20,000 (Intern) — ₹55,000 (Manager)

---

### 3. `allowance`
Tracks HRA and other allowances per employee.

| Column | Type | Description |
|--------|------|-------------|
| `allowance_id` | VARCHAR(6) | Primary Key |
| `employee_id` | VARCHAR(5) | FK → employee |
| `hra` | DECIMAL(10,2) | House Rent Allowance |
| `other_allowance` | DECIMAL(10,2) | Miscellaneous allowance |
| `active` | TINYINT | Active status |

---

### 4. `deduction`
Tracks tax and PF deductions per employee.

| Column | Type | Description |
|--------|------|-------------|
| `deduction_id` | VARCHAR(6) | Primary Key |
| `employee_id` | VARCHAR(5) | FK → employee |
| `tax` | DECIMAL(10,2) | Income tax deduction |
| `pf` | DECIMAL(10,2) | Provident Fund deduction |
| `active` | TINYINT | Active status |

---

### 5. `attendance`
Records monthly attendance for each employee.

| Column | Type | Description |
|--------|------|-------------|
| `attendance_id` | VARCHAR(6) | Primary Key |
| `employee_id` | VARCHAR(5) | FK → employee |
| `attendance_month` | VARCHAR(7) | Month (YYYY-MM format) |
| `present_days` | INT | Days present |
| `total_working_days` | INT | Total working days (26) |
| `active` | TINYINT | Active status |

**Attendance Range (Jan 2026):** 20 – 26 days present out of 26 working days

---

### 6. `payroll`
Stores the final computed net salary per employee per month.

| Column | Type | Description |
|--------|------|-------------|
| `payroll_id` | VARCHAR(6) | Primary Key |
| `employee_id` | VARCHAR(5) | FK → employee |
| `payroll_month` | VARCHAR(7) | Month (YYYY-MM format) |
| `net_salary` | DECIMAL(10,2) | Final net salary paid |
| `generated_date` | DATE | Date payroll was generated |

**Payroll Range (Jan 2026):** ₹19,500 — ₹60,000

---

## 👥 Sample Employee Data

| ID | Name | Department | Designation | Base Salary |
|----|------|------------|-------------|-------------|
| E01 | Amit Sharma | HR | HR Executive | ₹30,000 |
| E02 | Rohit Verma | IT | Software Engg | ₹45,000 |
| E08 | Rahul Jain | IT | Backend Dev | ₹50,000 |
| E13 | Manish Gupta | HR | HR Manager | ₹55,000 |
| E20 | Sahil Khan | IT | Data Analyst | ₹52,000 |
| E16 | Riya Joshi | Sales | Sales Intern | ₹20,000 |

---

## 🚀 How to Run

1. Open **MySQL Workbench** or any MySQL client.
2. Create a new database:
   ```sql
   CREATE DATABASE employee_payroll_system;
   USE employee_payroll_system;
   ```
3. Import the SQL file:
   ```bash
   mysql -u root -p employee_payroll_system < Employee_Payroll_Project.sql
   ```
   Or use **File → Run SQL Script** in MySQL Workbench.
4. All 6 tables will be created and populated automatically.

---

## 🔍 Sample Queries You Can Try

```sql
-- View all employees with their department
SELECT e.employee_name, d.department_name, e.designation, e.base_salary
FROM employee e
JOIN department d ON e.department_id = d.department_id;

-- View payroll summary for January 2026
SELECT e.employee_name, p.payroll_month, p.net_salary
FROM payroll p
JOIN employee e ON p.employee_id = e.employee_id
ORDER BY p.net_salary DESC;

-- View attendance percentage per employee
SELECT e.employee_name, a.present_days, a.total_working_days,
       ROUND((a.present_days / a.total_working_days) * 100, 2) AS attendance_pct
FROM attendance a
JOIN employee e ON a.employee_id = e.employee_id;

-- Total deductions per employee
SELECT e.employee_name, (d.tax + d.pf) AS total_deduction
FROM deduction d
JOIN employee e ON d.employee_id = e.employee_id;
```

---

## 🛠️ Technologies Used

| Tool | Purpose |
|------|---------|
| MySQL 8.0 | Database engine |
| MySQL Workbench | Design and query execution |
| SQL | DDL (schema) + DML (data insertion) |

---

## 🔑 Key Concepts Demonstrated

- Relational database design with **normalization**
- **Primary Keys** and **Foreign Keys** with referential integrity
- **One-to-Many** relationships (department → employees, employee → payroll)
- **DECIMAL** data type for precise financial calculations
- **Unique constraints** to prevent duplicate payroll entries per employee per month
- Data insertion using bulk `INSERT` statements

---

## 👤 Author

**Tejas**
SQL Project — Employee Payroll Management System using MySQL
