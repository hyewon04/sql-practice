SELECT empno, 
       ename, 
       deptno, 
       sal,
       ROUND(sal * (CASE deptno
                        WHEN 10 THEN 1.1
                        WHEN 20 THEN 1.15
                        WHEN 30 THEN 1.2
                        ELSE 1
                    END)
             ,2) new_sal,
       ROUND(sal * (CASE deptno
                        WHEN 10 THEN 1.1
                        WHEN 20 THEN 1.15
                        WHEN 30 THEN 1.2
                        ELSE 1
                    END) * 12
             ,2) new_annual_sal                         
  FROM emp
;  