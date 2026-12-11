-- ANSI
SELECT t1.empno,
       t1.ename,
        t1.sal,
        t2.grade
   FROM emp t1
  INNER JOIN salgrade t2
     ON t1.sal BETWEEN t2.losal AND t2.hisal
  WHERE t2.grade >= 4
  ORDER BY t2.grade;
     
-- ORACLE
SELECT t1.empno,
       t1.ename,
       t1.sal,
       t2.grade
  FROM emp t1, salgrade t2
 WHERE t1.sal BETWEEN t2.losal AND t2.hisal
   AND t2.grade >= 4;