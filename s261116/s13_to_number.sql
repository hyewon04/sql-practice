SELECT TO_NUMBER('1000') + 1 AS num1,
       TO_NUMBER('123.45') + 1 AS num2,
       TO_NUMBER('1,234,567','9,999,999') + 1 AS num3
  FROM dual;