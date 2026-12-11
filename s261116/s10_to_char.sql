SELECT TO_CHAR(1234,'9,999') AS num1,
       TO_CHAR(1234,'00000') AS num2,
       TO_CHAR(1234.567,'9,999.99') AS num3
  FROM dual;