SELECT A.ym,
       A.sales,
       (A.sales - A.prev_sales) sales_diff,
       ROUND(
       ((A.sales - A.prev_sales)/NULLIF(A.prev_sales,0)*100),2) 
       AS growth_rate
  FROM (
    SELECT ym,
           sales,
           LAG(sales,1,0) OVER(
            ORDER BY ym
           ) as prev_sales
    FROM(
        SELECT '2026-01' AS ym, 1000 AS sales FROM dual
        UNION ALL 
        SELECT '2026-02' AS ym, 1200 AS sales FROM dual
        UNION ALL 
        SELECT '2026-03' AS ym, 900 AS sales FROM dual
        UNION ALL 
        SELECT '2026-04' AS ym, 1500 AS sales FROM dual
    )
) A;