SELECT SUM(sal*12 + NVL(comm,0)) total_annual_sal
  FROM emp;