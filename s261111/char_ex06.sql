col customer_name for a12
col city for a5
col phone for a12
col new_phone for a12
SELECT customer_id,
       customer_name,
       city,
       phone,
       REPLACE(phone,
               SUBSTR(PHONE,INSTR(PHONE,')') + 1,INSTR(PHONE,'-')-INSTR(PHONE,')') - 1),
               '***')
       AS new_phone
  FROM TB_CUSTOMER;