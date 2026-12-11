SELECT ename,
       deptno,
       DECODE(deptno,10,'ACCOUNTING'
                    ,20,'RESEAECH'
                    ,30,'SALES'
                    ,40,'OPERATIONS'
                    ,'UNKNOWN') dname
  FROM emp 
 ORDER BY deptno;