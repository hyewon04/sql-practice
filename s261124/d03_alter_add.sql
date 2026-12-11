ALTER TABLE emp_alter
ADD (
    phone VARCHAR2(20),
    reg_date DATE DEFAULT SYSDATE
);