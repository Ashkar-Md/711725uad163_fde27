CREATE TABLE shelf (code TEXT PRIMARY KEY, title TEXT NOT NULL, place TEXT NOT NULL);
CREATE TABLE catalogue (code TEXT PRIMARY KEY, title TEXT NOT NULL, place TEXT NOT NULL);
INSERT INTO shelf VALUES ('B1', 'Atlas', 'A3'), ('B2', 'Poems', 'C1'), ('B4', 'Physics', 'A1');
INSERT INTO catalogue VALUES ('B1', 'Atlas', 'A3'), ('B2', 'Poems', 'C7'), ('B3', 'History', 'B2'), ('B5', 'Chemistry', 'A1');
