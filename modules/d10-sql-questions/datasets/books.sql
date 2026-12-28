CREATE TABLE books (id INTEGER PRIMARY KEY, title TEXT NOT NULL, author TEXT, pages INTEGER, copies INTEGER NOT NULL);
INSERT INTO books (id, title, author, pages, copies) VALUES
  (1, 'Python Basics', 'Rao', 320, 4),
  (2, 'Atlas of India', NULL, 210, 1),
  (3, 'Learn SQL', 'Mehta', 180, 0),
  (4, 'World History', 'Rao', 540, 2),
  (5, 'Clean Water', 'Das', NULL, 3),
  (6, 'Python for Data', 'Iyer', 410, 0),
  (7, 'Short Stories', 'Das', 180, 5);
