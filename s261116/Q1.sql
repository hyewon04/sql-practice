SELECT empno,
       ename,
       hiredate
  FROM emp
 WHERE hiredate >= '1981-01-01'
   AND hiredate <  '1982-01-01'
 ORDER BY hiredate,empno;