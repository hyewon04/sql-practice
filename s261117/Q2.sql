SELECT ename,
       sal,
       DECODE(MOD(SUBSTR(sal,-2,1),2),0,'EVEN','ODD')
       AS sal_type
  FROM emp;