CREATE TABLE hostel_list (reg TEXT PRIMARY KEY, name TEXT NOT NULL, room INTEGER, moved_in TEXT NOT NULL);
CREATE TABLE accounts (reg TEXT PRIMARY KEY, name TEXT NOT NULL, room INTEGER, paid INTEGER NOT NULL);
INSERT INTO hostel_list VALUES ('101', 'Asha Kumari', 12, '2026-12-01'), ('102', 'Ravi', 14, '2026-12-03'), ('104', 'Meena', 15, '2026-12-22'), ('105', 'John', 12, '2026-12-05'), ('107', 'Priya', 20, '2026-12-28');
INSERT INTO accounts VALUES ('101', 'Asha Kumary', 12, 4500), ('102', 'Ravi', 41, 4500), ('103', 'Kiran', 9, 4500), ('105', 'John', 12, 0);
