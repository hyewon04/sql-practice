-- 
SELECT t1.empno,
       t1.ename,
       (
        SELECT dname 
          FROM dept t2 
         WHERE t2.deptno = t1.deptno
       ) AS dname
  FROM emp t1;