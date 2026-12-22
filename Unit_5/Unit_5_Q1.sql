
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 5
-- Question: 5.1
-- Practical: Payroll Database

CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department VARCHAR(100),
    Basic_Pay NUMERIC(10,2),
    Allowances NUMERIC(10,2),
    Deductions NUMERIC(10,2)
);

CREATE TABLE Salary_Transaction (
    Transaction_ID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Employee_ID INT REFERENCES Employee(Employee_ID),
    Salary_Month DATE,
    Net_Salary NUMERIC(10,2)
);

INSERT INTO Employee VALUES
(1, 'Aman', 'IT', 30000, 5000, 2000),
(2, 'Riya', 'HR', 25000, 4000, 1500),
(3, 'Rahul', 'IT', 35000, 6000, 2500);

-- Function to calculate net salary

CREATE OR REPLACE FUNCTION calculate_salary(
    basic NUMERIC,
    allowance NUMERIC,
    deduction NUMERIC
)
RETURNS NUMERIC AS $$
BEGIN
    IF basic < 0 OR allowance < 0 OR deduction < 0 THEN
        RAISE EXCEPTION 'Salary values cannot be negative';
    END IF;

    RETURN basic + allowance - deduction;
END;
$$ LANGUAGE plpgsql;

-- Test function

SELECT calculate_salary(30000, 5000, 2000);

-- Procedure to process payroll

CREATE OR REPLACE PROCEDURE process_payroll(
    dept_name VARCHAR
)
LANGUAGE plpgsql
AS $$
DECLARE
    emp RECORD;
    salary NUMERIC;
BEGIN
    FOR emp IN
        SELECT * FROM Employee
        WHERE Department = dept_name
    LOOP
        salary := calculate_salary(
            emp.Basic_Pay,
            emp.Allowances,
            emp.Deductions
        );

        INSERT INTO Salary_Transaction(
            Employee_ID,
            Salary_Month,
            Net_Salary
        )
        VALUES (
            emp.Employee_ID,
            CURRENT_DATE,
            salary
        );
    END LOOP;
END;
$$;

-- Execute procedure

CALL process_payroll('IT');

-- Display salary transactions

SELECT * FROM Salary_Transaction;

-- Test invalid input

SELECT calculate_salary(-1000, 500, 200);
