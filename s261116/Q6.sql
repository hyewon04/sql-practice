SELECT profno,
       name,
       bonus,
       pay,
       TO_CHAR(pay*12 + NVL(bonus,0), '999,999') total,
       deptno
  FROM professor
 WHERE deptno = 201;