SELECT empno,
       ename,
       job
  FROM emp 
 ORDER BY 
          CASE job
               WHEN 'MANAGER' THEN 1
               WHEN 'CLERK'   THEN 2
               WHEN 'SALESMAN'THEN 3
               ELSE 4
           END ASC;