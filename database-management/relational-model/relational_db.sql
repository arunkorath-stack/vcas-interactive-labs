-- VCAS Interactive Labs, CYS4CJ204 Chapter 8: sample STUDENT relation (fictional data, dummy phone numbers).
-- Rows 1-3 are the deck's STUDENT relation. NULL = not known (phone), withheld (Sana's phone),
-- not yet known (Nila's CGPA) or not applicable (hostel_room of a day scholar).
CREATE TABLE student (
  regno       CHAR(8)      NOT NULL PRIMARY KEY,
  name        VARCHAR(40)  NOT NULL,
  phone       CHAR(10),
  cgpa        DECIMAL(3,1) CHECK (cgpa BETWEEN 0 AND 10),
  hostel_room VARCHAR(5)
);
INSERT INTO student VALUES ('VC24CS01', 'Anjali', '9000000001', 8.2, 'H-12');
INSERT INTO student VALUES ('VC24CS02', 'Fahad',  NULL,         7.9, NULL);
INSERT INTO student VALUES ('VC24CS03', 'Meera',  '9000000003', 9.1, NULL);
INSERT INTO student VALUES ('VC24CS04', 'Arjun',  '9000000004', 7.9, 'H-07');
INSERT INTO student VALUES ('VC24CS05', 'Nila',   '9000000005', NULL, NULL);
INSERT INTO student VALUES ('VC24CS06', 'Sana',   NULL,         8.6, 'H-03');
