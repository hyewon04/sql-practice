-- col total for 99999
-- SELECT COUNT(*) total,
--        COUNT(DECODE(area,'02',1))  SEOUL,
--        COUNT(DECODE(area,'031',1)) GYEONGGI,
--        COUNT(DECODE(area,'051',1)) BUSAN,
--        COUNT(DECODE(area,'052',1)) ULSAN,
--        COUNT(DECODE(area,'053',1)) DAEGU,
--        COUNT(DECODE(area,'055',1)) GYEONGANM
--   FROM(
--     SELECT SUBSTR(tel,1,(INSTR(tel,')') - 1)) AS area
--       FROM student
--   );

col total for 99999
SELECT *
  FROM(
    SELECT COUNT(tel) OVER() total,
           SUBSTR(tel,1,(INSTR(tel,')') - 1)) AS area
      FROM student
  )
  PIVOT(
    COUNT(area)
    FOR area
    IN(
        '02'  AS SEOUL
       ,'031' AS GYEONGGI
       ,'051' AS BUSAN 
       ,'052' AS ULSAN
       ,'053' AS DAEGU
       ,'055' AS GYEONGANM 
    )
  );