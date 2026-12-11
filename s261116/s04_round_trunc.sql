SELECT TO_CHAR(
                ROUND(DATE '2026-11-16','MONTH'),
                'YYYY/MM/DD'
                )AS round_mm,
       TO_CHAR(
                TRUNC(DATE '2026-11-16','MONTH'),
                'YYYY/MM/DD'
                )AS trunc_mm
  FROM dual;