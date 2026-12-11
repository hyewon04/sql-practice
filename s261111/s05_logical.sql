SELECT ename,
       job
    FROM emp
    WHERE NOT job = 'MANAGER';