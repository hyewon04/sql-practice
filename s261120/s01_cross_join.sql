-- cat_a
DROP TABLE cat_a;

CREATE TABLE cat_a(
    no NUMBER,
    name VARCHAR2(1)
);

INSERT INTO cat_a VALUES(1,'A');
INSERT INTO cat_a VALUES(2,'B');

-- cat_b
DROP TABLE cat_b;

CREATE TABLE cat_b(
    no NUMBER,
    name VARCHAR2(1)
);

INSERT INTO cat_b VALUES(1,'C');
INSERT INTO cat_b VALUES(2,'D');

-- cat_c
DROP TABLE cat_c;

CREATE TABLE cat_c(
    no NUMBER,
    name VARCHAR2(1)
);

INSERT INTO cat_c VALUES(1,'E');
INSERT INTO cat_c VALUES(2,'F');

COMMIT;