-- VCAS Interactive Labs: shared sample "college" database for CYS4CJ204 DBMS labs.
-- Fictional sample data (names, register numbers, phones and marks are made up).
-- Written in standard SQL that also runs in SQLite (sql.js). Copy this block into later chapter labs.
-- Chapter 3 copy: as Chapter 2 (CHECK on marks.internal), plus CHECK (semester BETWEEN 1 AND 8) on student
-- (deck slide 32) and a small book_loan table for the library view (deck slides 17 and 35).
CREATE TABLE student (
  regno      CHAR(12)    NOT NULL PRIMARY KEY,
  name       VARCHAR(40) NOT NULL,
  programme  VARCHAR(10) NOT NULL,
  semester   INTEGER     NOT NULL CHECK (semester BETWEEN 1 AND 8),
  phone      CHAR(10),
  attendance INTEGER     CHECK (attendance BETWEEN 0 AND 100)
);
CREATE TABLE course (
  course_code CHAR(9)     NOT NULL PRIMARY KEY,
  title       VARCHAR(60) NOT NULL,
  semester    INTEGER     NOT NULL
);
CREATE TABLE marks (
  regno       CHAR(12) NOT NULL REFERENCES student(regno),
  course_code CHAR(9)  NOT NULL REFERENCES course(course_code),
  internal    INTEGER CHECK (internal BETWEEN 0 AND 30),
  external    INTEGER,
  PRIMARY KEY (regno, course_code)
);
CREATE TABLE fees (
  regno      CHAR(12) NOT NULL REFERENCES student(regno),
  semester   INTEGER  NOT NULL,
  status     CHAR(4)  NOT NULL CHECK (status IN ('PAID', 'DUE')),
  receipt_no INTEGER,
  PRIMARY KEY (regno, semester)
);
CREATE TABLE book_loan (
  accession_no INTEGER     NOT NULL PRIMARY KEY,
  regno        CHAR(12)    NOT NULL REFERENCES student(regno),
  title        VARCHAR(60) NOT NULL
);
INSERT INTO student VALUES ('VCAS24CY0001', 'Anu',     'CYS', 4, '9000000001', 92);
INSERT INTO student VALUES ('VCAS24CY0002', 'Rahul',   'CYS', 4, '9000000002', 71);
INSERT INTO student VALUES ('VCAS24CY0003', 'Fathima', 'CYS', 4, '9000000003', 88);
INSERT INTO student VALUES ('VCAS24CY0004', 'Nihal',   'CYS', 4, '9000000004', 79);
INSERT INTO student VALUES ('VCAS24CY0005', 'Sneha',   'CYS', 4, '9000000005', 95);
INSERT INTO student VALUES ('VCAS24CY0006', 'Arjun',   'CYS', 4, '9000000006', 68);
INSERT INTO student VALUES ('VCAS24CY0007', 'Aysha',   'CYS', 4, '9000000007', 84);
INSERT INTO student VALUES ('VCAS24CY0008', 'Vishnu',  'CYS', 4, '9000000008', 76);
INSERT INTO course VALUES ('CYS4CJ203', 'Object Oriented Programming in Java', 4);
INSERT INTO course VALUES ('CYS4CJ204', 'Database Management System', 4);
INSERT INTO course VALUES ('CYS4CJ205', 'Computer Networks', 4);
INSERT INTO marks VALUES ('VCAS24CY0001', 'CYS4CJ203', 16, 61);
INSERT INTO marks VALUES ('VCAS24CY0001', 'CYS4CJ204', 17, 68);
INSERT INTO marks VALUES ('VCAS24CY0001', 'CYS4CJ205', 18, 64);
INSERT INTO marks VALUES ('VCAS24CY0002', 'CYS4CJ203', 12, 40);
INSERT INTO marks VALUES ('VCAS24CY0002', 'CYS4CJ204', 13, 45);
INSERT INTO marks VALUES ('VCAS24CY0002', 'CYS4CJ205', 11, 38);
INSERT INTO marks VALUES ('VCAS24CY0003', 'CYS4CJ203', 18, 70);
INSERT INTO marks VALUES ('VCAS24CY0003', 'CYS4CJ204', 19, 72);
INSERT INTO marks VALUES ('VCAS24CY0003', 'CYS4CJ205', 17, 66);
INSERT INTO marks VALUES ('VCAS24CY0004', 'CYS4CJ203', 15, 55);
INSERT INTO marks VALUES ('VCAS24CY0004', 'CYS4CJ204', 14, 58);
INSERT INTO marks VALUES ('VCAS24CY0004', 'CYS4CJ205', 16, 60);
INSERT INTO marks VALUES ('VCAS24CY0005', 'CYS4CJ203', 19, 74);
INSERT INTO marks VALUES ('VCAS24CY0005', 'CYS4CJ204', 18, 71);
INSERT INTO marks VALUES ('VCAS24CY0005', 'CYS4CJ205', 19, 75);
INSERT INTO marks VALUES ('VCAS24CY0006', 'CYS4CJ203', 10, 36);
INSERT INTO marks VALUES ('VCAS24CY0006', 'CYS4CJ204', 12, 41);
INSERT INTO marks VALUES ('VCAS24CY0006', 'CYS4CJ205', 11, 44);
INSERT INTO marks VALUES ('VCAS24CY0007', 'CYS4CJ203', 17, 63);
INSERT INTO marks VALUES ('VCAS24CY0007', 'CYS4CJ204', 16, 66);
INSERT INTO marks VALUES ('VCAS24CY0007', 'CYS4CJ205', 18, 59);
INSERT INTO marks VALUES ('VCAS24CY0008', 'CYS4CJ203', 14, 52);
INSERT INTO marks VALUES ('VCAS24CY0008', 'CYS4CJ204', 15, 57);
INSERT INTO marks VALUES ('VCAS24CY0008', 'CYS4CJ205', 13, 49);
INSERT INTO fees VALUES ('VCAS24CY0001', 4, 'PAID', 4101);
INSERT INTO fees VALUES ('VCAS24CY0002', 4, 'DUE',  NULL);
INSERT INTO fees VALUES ('VCAS24CY0003', 4, 'PAID', 4102);
INSERT INTO fees VALUES ('VCAS24CY0004', 4, 'PAID', 4103);
INSERT INTO fees VALUES ('VCAS24CY0005', 4, 'PAID', 4104);
INSERT INTO fees VALUES ('VCAS24CY0006', 4, 'DUE',  NULL);
INSERT INTO fees VALUES ('VCAS24CY0007', 4, 'PAID', 4105);
INSERT INTO fees VALUES ('VCAS24CY0008', 4, 'PAID', 4106);
INSERT INTO book_loan VALUES (1201, 'VCAS24CY0001', 'Database System Concepts');
INSERT INTO book_loan VALUES (1202, 'VCAS24CY0001', 'Database Management Systems');
INSERT INTO book_loan VALUES (1203, 'VCAS24CY0003', 'Fundamentals of Database Systems');
INSERT INTO book_loan VALUES (1204, 'VCAS24CY0008', 'Database System Concepts');
