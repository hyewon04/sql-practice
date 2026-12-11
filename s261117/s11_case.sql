SELECT empno,
       ename,
       deptno,
       CASE deptno
            WHEN 10 THEN 'ACCOUNTING'
            WHEN 20 THEN 'RESEARCH'
            WHEN 30 THEN 'SALES'
            WHEN 40 THEN 'OPERATIONS'
            ELSE 'UNKNOWN'
       END dname
  FROM emp;