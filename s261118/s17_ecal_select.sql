col SUN for 99
col MON for 99
col TUE for 99
col WED for 99
col THU for 99
col FRI for 99
col SAT for 99
SELECT 
       DECODE(day_of_week,'SUN',TO_NUMBER(dayno)) SUN,
       DECODE(day_of_week,'MON',TO_NUMBER(dayno)) MON,
       DECODE(day_of_week,'TUE',TO_NUMBER(dayno)) TUE,
       DECODE(day_of_week,'WED',TO_NUMBER(dayno)) WED,
       DECODE(day_of_week,'THU',TO_NUMBER(dayno)) THU,
       DECODE(day_of_week,'FRI',TO_NUMBER(dayno)) FRI,
       DECODE(day_of_week,'SAT',TO_NUMBER(dayno)) SAT
  FROM ecal
 WHERE year = 2025
   AND month = 12
;