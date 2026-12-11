SELECT row_no,
       CEIL(row_no/3) AS page_no,
       empno,
       ename,
       deptno
  FROM(
        SELECT ROW_NUMBER() OVER(ORDER BY empno) as row_no,
               empno,
               ename,
               deptno
          FROM emp
        );