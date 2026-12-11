SELECT ADD_MONTHS(SYSDATE,-2) AS before_2_months,
       ADD_MONTHS(SYSDATE,2)  AS after_2_months,
       ADD_MONTHS(DATE'2026-11-12',2)  AS after_2_months,
       ADD_MONTHS(DATE'2024-01-31',1)  AS months
  FROM dual;