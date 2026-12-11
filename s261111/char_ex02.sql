col customer_name for a12
col city for a5
col phone for a16
col "domain" for a10
SELECT customer_id,
       customer_name,
       city,
       phone,
       SUBSTR(email,INSTR(email,'@') + 1) AS "domain"
  FROM TB_CUSTOMER;