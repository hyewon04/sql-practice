CREATE TABLE TB_CUSTOMER (
    CUSTOMER_ID   NUMBER(5) PRIMARY KEY,
    CUSTOMER_NAME VARCHAR2(30) NOT NULL,
    CITY          VARCHAR2(30),
    PHONE         VARCHAR2(20),
    EMAIL         VARCHAR2(100)
);

INSERT INTO TB_CUSTOMER VALUES
(1, '김철수', '서울', '02)1234-5678', 'kim@naver.com');

INSERT INTO TB_CUSTOMER VALUES
(2, '이영희', '경기', '031)234-5678', 'lee@gmail.com');

INSERT INTO TB_CUSTOMER VALUES
(3, '박민수', '인천', '032)345-6789', 'park@daum.net');

INSERT INTO TB_CUSTOMER VALUES
(4, '최지훈', '부산', '051)456-7890', 'choi@naver.com');

INSERT INTO TB_CUSTOMER VALUES
(5, '정수진', '대구', '053)567-8901', 'jung@gmail.com');

INSERT INTO TB_CUSTOMER VALUES
(6, '강민호', '광주', '062)678-9012', 'kang@daum.net');

INSERT INTO TB_CUSTOMER VALUES
(7, '윤서연', '대전', '042)789-0123', 'yoon@naver.com');

INSERT INTO TB_CUSTOMER VALUES
(8, '장현우', '울산', '052)890-1234', 'jang@gmail.com');

INSERT INTO TB_CUSTOMER VALUES
(9, '한지민', '강원', '033)901-2345', 'han@daum.net');

INSERT INTO TB_CUSTOMER VALUES
(10, '오세훈', '제주', '064)123-4567', 'oh@naver.com');

COMMIT;