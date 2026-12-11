col "LISTAGG" for a40
SELECT deptno,
       LISTAGG(ename,','
        ON OVERFLOW TRUNCATE '...' WITH COUNT)
         WITHIN GROUP (ORDER BY ename) "LISTAGG"
  FROM emp
 GROUP BY deptno
 ORDER BY deptno
 ;