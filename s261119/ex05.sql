col "대출일자" for a10
SELECT l_code  as "대출종목코드",
       l_store as "대출지점",
       l_date  as "대출일자",
       l_qty   as "대출건수",
       l_total as "대출액",
       SUM(l_total) OVER(
        PARTITION BY l_code,l_store
        ORDER BY l_total) as "누적대출금액"
  FROM loan;