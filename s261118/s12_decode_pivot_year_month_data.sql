SELECT year,
       MAX(DECODE(month,1 ,month,null)) m1 ,
       MAX(DECODE(month,2 ,month,null)) m2 ,
       MAX(DECODE(month,3 ,month,null)) m3 ,
       MAX(DECODE(month,4 ,month,null)) m4 ,
       MAX(DECODE(month,5 ,month,null)) m5 ,
       MAX(DECODE(month,6 ,month,null)) m6 ,
       MAX(DECODE(month,7 ,month,null)) m7 ,
       MAX(DECODE(month,8 ,month,null)) m8 ,
       MAX(DECODE(month,9 ,month,null)) m9 ,
       MAX(DECODE(month,10,month,null)) m10,
       MAX(DECODE(month,11,month,null)) m11,
       MAX(DECODE(month,12,month,null)) m12
  FROM year_month
 GROUP BY year;