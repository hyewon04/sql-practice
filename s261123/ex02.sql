col name for a20
col position for a25

-- ANSI
SELECT t1.name,
       t1.position,
       TO_CHAR(t1.pay, '999,999,999') pay,
       TO_CHAR(t2.s_pay, '999,999,999') AS "Low PAY",
       TO_CHAR(t2.e_pay, '999,999,999') AS "High Pay"
  FROM emp2 t1
 INNER JOIN p_grade t2
    ON t1.position = t2.position;
    
-- ORACLE
SELECT t1.name,
       t1.position,
       TO_CHAR(t1.pay, '999,999,999') pay,
       TO_CHAR(t2.s_pay, '999,999,999') AS "Low PAY",
       TO_CHAR(t2.e_pay, '999,999,999') AS "High Pay"
  FROM emp2 t1, p_grade t2
 WHERE t1.position = t2.position;