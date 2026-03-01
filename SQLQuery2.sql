USE commercial;

SELECT 
    EMPLOYEE_NUMBER as Numero_d_employee,
    FIRST_NAME as Prenom,
    LAST_NAME as Nom,
    DATEDIFF(YY, BIRTH_DATE, GETDATE()) -
        CASE
            WHEN (MONTH(BIRTH_DATE) > MONTH(GETDATE())) OR
                 (MONTH(BIRTH_DATE) = MONTH(GETDATE()) AND DAY(BIRTH_DATE) > DAY(GETDATE()))
            THEN 1 ELSE 0
        END AS Age,
    DATEDIFF(YY, HIRE_DATE, GETDATE()) -
        CASE
            WHEN (MONTH(HIRE_DATE) > MONTH(GETDATE())) OR
                 (MONTH(HIRE_DATE) = MONTH(GETDATE()) AND DAY(HIRE_DATE) > DAY(GETDATE()))
            THEN 1 ELSE 0
        END AS Anciennete
FROM EMPLOYEES
WHERE (TITLE = 'Mr.' OR TITLE = 'Dr.')
AND (SALARY + ISNULL(COMMISSION, 0)) >= 8000
ORDER BY HIRE_DATE;