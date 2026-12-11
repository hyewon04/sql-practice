SELECT empno,
       ename,
       deptno,
       sal
  FROM emp
 ORDER BY 
          CASE deptno
               WHEN 30 THEN 1
               WHEN 10 THEN 2
               WHEN 20 THEN 3
               ELSE 4
           END,
           sal DESC,
           empno ASC;