col sal_grade for a10
SELECT empno,
       ename,
       sal,
       CASE 
            WHEN sal >= 3000 THEN 'A'
            WHEN sal >= 2000 THEN 'B'
            WHEN sal >= 1000 THEN 'C'
            ELSE 'D'
       END sal_grade
  FROM emp;