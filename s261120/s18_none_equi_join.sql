-- ANSI
SELECT t2.grade,
       COUNT(*) AS emp_cnt,
       MIN(t1.sal) as min_sal,
       MAX(t1.sal) as max_sal
  FROM emp t1
 INNER JOIN salgrade t2
    ON t1.sal BETWEEN t2.losal AND t2.hisal
 GROUP BY t2.grade
 ORDER BY t2.grade;
 
-- ORACLE
SELECT t2.grade,
       COUNT(*) AS emp_cnt,
       MIN(t1.sal) as min_sal,
       MAX(t1.sal) as max_sal
  FROM emp t1, salgrade t2
 WHERE t1.sal BETWEEN t2.losal AND t2.hisal
 GROUP BY t2.grade
 ORDER BY t2.grade;