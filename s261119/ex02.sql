col JAN for A6
col FEB for A6
col MAR for A6
col APR for A6
col MAY for A6
col JUN for A6
col JUL for A6
col AUG for A6
col SEP for A6
col OCT for A6
col NOV for A6
-- col DEC for A6
-- col total for A6
-- 
-- SELECT COUNT(*)||'EA' total,
--        COUNT(DECODE(mm_birth,'01','X',NULL))||'EA' JAN,
--        COUNT(DECODE(mm_birth,'02','X',NULL))||'EA'FEB,
--        COUNT(DECODE(mm_birth,'03','X',NULL))||'EA' MAR,
--        COUNT(DECODE(mm_birth,'04','X',NULL))||'EA' APR,
--        COUNT(DECODE(mm_birth,'05','X',NULL))||'EA' MAY,
--        COUNT(DECODE(mm_birth,'06','X',NULL))||'EA' JUN,
--        COUNT(DECODE(mm_birth,'07','X',NULL))||'EA' JUL,
--        COUNT(DECODE(mm_birth,'08','X',NULL))||'EA' AUG,
--        COUNT(DECODE(mm_birth,'09','X',NULL))||'EA' SEP,
--        COUNT(DECODE(mm_birth,'10','X',NULL))||'EA' OCT,
--        COUNT(DECODE(mm_birth,'11','X',NULL))||'EA' NOV,
--        COUNT(DECODE(mm_birth,'12','X',NULL))||'EA' DEC
--   FROM(
--     SELECT TO_CHAR(birthday,'MM') mm_birth
--       FROM student
-- );

SELECT total||'EA' total
       ,jan ||'EA'  jan
       ,feb ||'EA'  feb
       ,mar ||'EA'  mar
       ,apr ||'EA'  apr
       ,may ||'EA'  may
       ,jun ||'EA'  jun
       ,jul ||'EA'  jul
       ,aug ||'EA'  aug
       ,sep ||'EA'  sep
       ,oct ||'EA'  oct
       ,nov ||'EA'  nov
       ,dec ||'EA'  dec
  FROM(
    SELECT *
    FROM( SELECT COUNT(*) over () total,
                   TO_CHAR(birthday, 'MM') mm
            FROM student
        ) pivot (
            COUNT(mm) FOR mm IN (
                '01' jan,
                '02' feb,
                '03' mar,
                '04' apr,
                '05' may,
                '06' jun,
                '07' jul,
                '08' aug,
                '09' sep,
                '10' oct,
                '11' nov,
                '12' dec
            )
        )        
    )    
;