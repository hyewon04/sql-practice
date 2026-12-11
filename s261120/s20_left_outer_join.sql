-- ANSI LEFT OUTER JOIN
SELECT t1.deptno,
       t1.dname,
       COUNT(t2. empno) emp_cnt
  FROM dept t1
  LEFT OUTER JOIN emp t2
    ON t1.deptno = t2.deptno
  GROUP BY t1.deptno, t1.dname;
    
-- ORACLE LEFT OUTER JOIN
SELECT t1.deptno,
       t1.dname,
       count(t2. empno) emp_cnt
  FROM dept t1, emp t2
 WHERE t1.deptno = t2.deptno(+) 
 GROUP BY t1.deptno,t1.dname
 ORDER BY t1.deptno,t1.dname;