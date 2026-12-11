col "15%_UP" for a12
SELECT empno,
       ename,
       TO_CHAR(hiredate, 'YYYY/MM/DD') as hiredate,
       TO_CHAR(sal, '$9,999') as sal,
       TO_CHAR(comm, '$9,999') as comm,
       TO_CHAR(sal*12+comm,'$999,999') as annual_sal,
       TO_CHAR((sal*12+comm)*1.15,'$999,999') as "15%_UP"
  FROM emp
 WHERE comm IS NOT NULL;