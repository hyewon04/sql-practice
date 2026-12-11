-- 자신의 부서 평균 급여보다 많이 받는 사원 조회

SELECT t1.empno,
       t1.ename,
       t1.deptno,
       T1.sal
  FROM emp t1
 WHERE t1.sal > (
    SELECT AVG(t2.sal)
      FROM emp t2
     WHERE t2.deptno = t1.deptno
 )
ORDER BY t1.deptno, t1.empno
;

-- JOIN으로 변환
SELECT t1.empno,
       t1.ename,
       t1.deptno,
       T1.sal
  FROM emp t1
  JOIN (SELECT AVG(sal) dept_avg_sal,
               deptno
         FROM emp 
        GROUP BY deptno) t2
    ON t1.deptno = t2.deptno
  WHERE t1.sal > t2.dept_avg_sal
 ORDER BY t1.deptno, t1.empno
;