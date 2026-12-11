SELECT AVG(comm) AS avg_comm1,
       AVG(NVL(comm,0)) AS avg_comm2
  FROM emp;