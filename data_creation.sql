
-- ==========================================
-- CLEANUP: DROP EXISTING OBJECTS IF THEY EXIST
-- ==========================================

-- Drop View
BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW UserSummary';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

-- Drop Triggers
BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_users_id';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_occupation_id';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER trg_city_id';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4080 THEN RAISE; END IF;
END;
/

-- Drop Tables (Child first)
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE USERS CASCADE CONSTRAINTS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE OCCUPATION CASCADE CONSTRAINTS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE CITY CASCADE CONSTRAINTS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

-- Drop Sequences
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE user_id_seq';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE occupation_id_seq';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE city_id_seq';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN RAISE; END IF;
END;
/



CREATE TABLE OCCUPATION (
    occupation_id NUMBER(5),
    occupation_name VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_occupation
        PRIMARY KEY (occupation_id),

    CONSTRAINT uq_occupation_name
        UNIQUE (occupation_name)
);

CREATE TABLE CITY (
    city_id NUMBER(5),
    city_name VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_city
        PRIMARY KEY (city_id),

    CONSTRAINT uq_city_name
        UNIQUE (city_name)
);

CREATE TABLE USERS (
    user_id NUMBER(10),
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    occupation_id NUMBER(5),
    city_id NUMBER(5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,

    CONSTRAINT pk_users
        PRIMARY KEY (user_id),

    CONSTRAINT uq_users_email
        UNIQUE (email),

    CONSTRAINT fk_users_occupation
        FOREIGN KEY (occupation_id)
        REFERENCES OCCUPATION(occupation_id),

    CONSTRAINT fk_users_city
        FOREIGN KEY (city_id)
        REFERENCES CITY(city_id)
);

CREATE SEQUENCE user_id_seq
START WITH 1
INCREMENT BY 1
NOCYCLE
CACHE 20;

CREATE SEQUENCE occupation_id_seq
START WITH 1
INCREMENT BY 1
NOCYCLE
CACHE 10;

CREATE SEQUENCE city_id_seq
START WITH 1
INCREMENT BY 1
NOCYCLE
CACHE 10;

CREATE INDEX idx_users_name
ON USERS(first_name, last_name);

CREATE INDEX idx_users_occupation
ON USERS(occupation_id);

CREATE INDEX idx_users_city
ON USERS(city_id);

CREATE OR REPLACE TRIGGER trg_users_id
BEFORE INSERT ON USERS
FOR EACH ROW
WHEN (NEW.user_id IS NULL)
BEGIN
    :NEW.user_id := user_id_seq.NEXTVAL;
END;
/

CREATE OR REPLACE VIEW UserSummary AS
SELECT
    u.user_id,
    u.first_name || ' ' || u.last_name AS full_name,
    u.email,
    o.occupation_name,
    c.city_name,
    u.created_at
FROM USERS u
LEFT JOIN OCCUPATION o
    ON u.occupation_id = o.occupation_id
LEFT JOIN CITY c
    ON u.city_id = c.city_id;

COMMENT ON TABLE USERS IS
'Stores registered application users';

COMMENT ON TABLE CITY IS
'Stores available cities';

COMMENT ON TABLE OCCUPATION IS
'Stores available occupations';

COMMENT ON COLUMN USERS.email IS
'Unique email address of each user';

COMMENT ON COLUMN USERS.created_at IS
'Timestamp when the user record was created';

INSERT INTO OCCUPATION VALUES
(occupation_id_seq.NEXTVAL, 'Software Engineer');

INSERT INTO OCCUPATION VALUES
(occupation_id_seq.NEXTVAL, 'Data Scientist');

INSERT INTO OCCUPATION VALUES
(occupation_id_seq.NEXTVAL, 'Product Manager');

INSERT INTO CITY VALUES
(city_id_seq.NEXTVAL, 'Cairo');

INSERT INTO CITY VALUES
(city_id_seq.NEXTVAL, 'Fayoum');

INSERT INTO CITY VALUES
(city_id_seq.NEXTVAL, 'Alexandria');

INSERT INTO USERS (
    first_name, last_name, email,
    occupation_id, city_id
)
VALUES (
    'Omnia', 'Ayman', 'omnia@example.com',
    1, 2
);

COMMIT;