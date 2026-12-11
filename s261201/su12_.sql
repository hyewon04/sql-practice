-- STEP2. WITH_TEST1 테이블 생성, 500만 건 입력

-- 테이블 생성
CREATE TABLE WITH_TEST1(
    no NUMBER,
    name VARCHAR2(19 CHAR),
    pay NUMBER(7)
)
tablespace users
;

-- 500만 건 입력
begin 
    FOR i IN 1..5000000 LOOP
        INSERT INTO WITH_TEST1 (
            NO,
            NAME,
            PAY
        ) VALUES ( i, 
                   DBMS_RANDOM.STRING('A',5),
                   DBMS_RANDOM.VALUE(7,9999999));
    END LOOP;
    COMMIT;
END;
/
SELECT COUNT(*) FROM with_test1;

-- STEP 3.  MIN, MAX으로 최대값과 최소값의 차이 구하기.(sql실행 시간 측정:)
SELECT MAX(pay) - MIN(pay) AS DIFF
  FROM with_test1;

-- STEP 4.  인덱스(PAY) 생성 후 MIN, MAX으로 최대값과 최소값의 차이 구하기.
--INDEX 
CREATE INDEX IDX_WITH_TEST1_PAY ON with_test1(PAY);

--INDEX를 사용
SELECT MAX(pay) - MIN(pay) AS DIFF
  FROM with_test1
 WHERE pay > 0; 

-- STEP 5. WITH절로 최대값 최소값  차이 구하기.
WITH A AS (
    SELECT /*+ index_desc(w IDX_WITH_TEST1_PAY) */ MAX(pay) max_pay
    FROM with_test1 w
    WHERE pay > 0
    AND ROWNUM = 1    
),
B AS (
    SELECT /*+ index(w IDX_WITH_TEST1_PAY) */ MIN(pay)  min_pay
    FROM with_test1 w
    WHERE pay > 0
    AND ROWNUM = 1
)
SELECT A.max_pay - B.min_pay
  FROM A
 CROSS JOIN B 
; 