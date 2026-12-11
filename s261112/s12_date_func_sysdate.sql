CREATE TABLE audit_log (
    seq NUMBER,
    log_date DATE DEFAULT SYSDATE,
    long_logdate TIMESTAMP DEFAULT SYSTIMESTAMP
);

INSERT INTO audit_log (seq) VALUES (1);
COMMIT;

col long_logdate for a40
SELECT *
  FROM audit_log;