WITH EmployeesWithHighSalary AS (
    SELECT DISTINCT
        e.EMP_ID,
        e.FIRST_NAME,
        e.LAST_NAME,
        e.DOB,
        e.DEPARTMENT,
        d.DEPARTMENT_ID,
        d.DEPARTMENT_NAME,
        CASE 
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, e.DOB, GETDATE()), e.DOB) > GETDATE()
            THEN DATEDIFF(YEAR, e.DOB, GETDATE()) - 1
            ELSE DATEDIFF(YEAR, e.DOB, GETDATE())
        END AS AGE
    FROM 
        EMPLOYEE e
    INNER JOIN 
        DEPARTMENT d ON e.DEPARTMENT = d.DEPARTMENT_ID
    WHERE 
        EXISTS (
            SELECT 1 
            FROM PAYMENTS p 
            WHERE p.EMP_ID = e.EMP_ID 
            AND p.AMOUNT > 70000
        )
),
RankedEmployees AS (
    SELECT 
        EMP_ID,
        DEPARTMENT_ID,
        DEPARTMENT_NAME,
        FIRST_NAME,
        LAST_NAME,
        AGE,
        ROW_NUMBER() OVER (PARTITION BY DEPARTMENT_ID ORDER BY EMP_ID) AS rn
    FROM 
        EmployeesWithHighSalary
),
Top10Employees AS (
    SELECT 
        DEPARTMENT_ID,
        DEPARTMENT_NAME,
        FIRST_NAME,
        LAST_NAME,
        AGE
    FROM 
        RankedEmployees
    WHERE 
        rn <= 10
)
SELECT 
    DEPARTMENT_NAME,
    CAST(AVG(CAST(AGE AS FLOAT)) AS DECIMAL(10, 2)) AS AVERAGE_AGE,
    STRING_AGG(CONCAT(FIRST_NAME, ' ', LAST_NAME), ', ') WITHIN GROUP (ORDER BY FIRST_NAME, LAST_NAME) AS EMPLOYEE_LIST
FROM 
    Top10Employees
GROUP BY 
    DEPARTMENT_ID, DEPARTMENT_NAME
ORDER BY 
    DEPARTMENT_ID DESC;
