SELECT ename,
       hiredate,
       SYSDATE - hiredate AS "근속일수"
  FROM emp 
 WHERE deptno = 10;