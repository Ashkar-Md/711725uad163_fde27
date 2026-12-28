CREATE TABLE schools (code TEXT PRIMARY KEY, name TEXT NOT NULL, area TEXT NOT NULL);
CREATE TABLE orders (school TEXT NOT NULL, day TEXT NOT NULL, meals INTEGER NOT NULL);
CREATE TABLE deliveries (school TEXT NOT NULL, day TEXT NOT NULL, meals INTEGER NOT NULL);
INSERT INTO schools VALUES ('S1', 'Hill School', 'North'), ('S2', 'River School', 'North'), ('S3', 'Garden School', 'South'), ('S4', 'Lake School', 'South');
INSERT INTO orders VALUES ('S1', '2027-01-11', 120), ('S2', '2027-01-11', 80), ('S3', '2027-01-11', 200), ('S4', '2027-01-11', 50), ('S1', '2027-01-12', 120);
INSERT INTO deliveries VALUES ('S1', '2027-01-11', 100), ('S1', '2027-01-11', 20), ('S2', '2027-01-11', 95), ('S3', '2027-01-11', 160), ('S1', '2027-01-12', 90);
