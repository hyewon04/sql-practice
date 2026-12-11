col customer_name for a12
col city for a5
col phone for a16
col email for a22
col area_code for a9
SELECT customer_id,
       customer_name,
       city,
       phone,
       SUBSTR(PHONE,1,(INSTR(PHONE,')') - 1)) AS area_code,
       email
  FROM TB_CUSTOMER
  WHERE SUBSTR(PHONE,1,(INSTR(PHONE,')') - 1))
        IN (02, 031);