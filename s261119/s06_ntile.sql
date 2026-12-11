SELECT empno,
       ename,
       sal,
       NTILE(4) OVER(
         ORDER BY sal DESC, empno
       ) sal_grade
  FROM emp;