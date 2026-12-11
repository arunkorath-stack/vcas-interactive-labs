-- VCAS Interactive Labs, CYS4CJ204 Chapter 9: the COLLEGE schema with its integrity constraints.
-- Fictional sample data (names, register numbers, HODs, grades and CGPAs are made up).
-- Run with PRAGMA foreign_keys = ON (SQLite checks foreign keys only when this is on).
-- STRICT makes SQLite enforce column types (standard SQL always does).
CREATE TABLE department (
  dnumber INTEGER NOT NULL PRIMARY KEY,
  dname   TEXT    NOT NULL UNIQUE,
  hod     TEXT
) STRICT;
CREATE TABLE student (
  regno    TEXT    NOT NULL PRIMARY KEY,
  name     TEXT    NOT NULL,
  deptno   INTEGER REFERENCES department (dnumber),
  semester INTEGER NOT NULL CONSTRAINT semester_range CHECK (semester BETWEEN 1 AND 8),
  cgpa     REAL    CONSTRAINT cgpa_range CHECK (cgpa BETWEEN 0 AND 10),
  CONSTRAINT cgpa_after_results CHECK (cgpa IS NULL OR semester >= 2)
) STRICT;
CREATE TABLE course (
  code     TEXT    NOT NULL PRIMARY KEY,
  title    TEXT    NOT NULL,
  semester INTEGER NOT NULL
) STRICT;
CREATE TABLE enrols (
  regno TEXT NOT NULL REFERENCES student (regno),
  code  TEXT NOT NULL REFERENCES course (code),
  grade TEXT,
  PRIMARY KEY (regno, code)
) STRICT;
-- Transition rule (semantic): the semester of a student can only increase.
CREATE TRIGGER semester_only_up
BEFORE UPDATE OF semester ON student
WHEN NEW.semester < OLD.semester
BEGIN
  SELECT RAISE(ABORT, 'semester can only increase (transition rule)');
END;
INSERT INTO department VALUES (1, 'Computer Science', 'Dr Rekha');
INSERT INTO department VALUES (2, 'Physics',          'Dr Suresh');
INSERT INTO department VALUES (3, 'Commerce',         'Dr Latha');
INSERT INTO student VALUES ('VC24CS01', 'Anjali', 1, 4, 8.2);
INSERT INTO student VALUES ('VC24CS02', 'Fahad',  1, 4, 7.9);
INSERT INTO student VALUES ('VC24CS03', 'Meera',  1, 4, 9.1);
INSERT INTO student VALUES ('VC24PH01', 'Arjun',  2, 4, 7.4);
INSERT INTO student VALUES ('VC24PH02', 'Nila',   2, 4, 8.8);
INSERT INTO student VALUES ('VC26CM01', 'Sana',   3, 1, NULL);
INSERT INTO course VALUES ('CYS4CJ203', 'Object Oriented Programming in Java', 4);
INSERT INTO course VALUES ('CYS4CJ204', 'Database Management System', 4);
INSERT INTO course VALUES ('CYS4CJ205', 'Computer Networks', 4);
INSERT INTO enrols VALUES ('VC24CS01', 'CYS4CJ204', 'A');
INSERT INTO enrols VALUES ('VC24CS01', 'CYS4CJ205', 'B+');
INSERT INTO enrols VALUES ('VC24CS02', 'CYS4CJ204', 'B');
INSERT INTO enrols VALUES ('VC24CS03', 'CYS4CJ204', 'A+');
INSERT INTO enrols VALUES ('VC24CS03', 'CYS4CJ203', 'A');
