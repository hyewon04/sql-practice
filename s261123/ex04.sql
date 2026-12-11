col cust_name for a20
col gift_name for a20

SELECT t1.gname AS cust_name,
       t1.point,
       t2.gname AS gift_name
  FROM customer t1
 INNER JOIN gift t2
    ON t2.gname = 'Notebook'
   AND t1.point >= t2.g_start
 ORDER BY point DESC;