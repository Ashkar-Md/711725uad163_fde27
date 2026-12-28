CREATE TABLE hostels (id INTEGER PRIMARY KEY, name TEXT NOT NULL, city TEXT NOT NULL, beds INTEGER NOT NULL);
CREATE TABLE tickets (id INTEGER PRIMARY KEY, title TEXT NOT NULL, hostel_id INTEGER, category TEXT NOT NULL, hours INTEGER, status TEXT NOT NULL);
CREATE TABLE visits (id INTEGER PRIMARY KEY, ticket_id INTEGER NOT NULL, worker TEXT NOT NULL, cost INTEGER NOT NULL);
INSERT INTO hostels (id, name, city, beds) VALUES
  (1, 'Lotus', 'Chennai', 120), (2, 'Jasmine', 'Chennai', 80), (3, 'Lily', 'Madurai', 150), (4, 'Orchid', 'Madurai', 60);
INSERT INTO tickets (id, title, hostel_id, category, hours, status) VALUES
  (1, 'Tap is leaking', 1, 'water', 30, 'open'), (2, 'No Wi-Fi in the hall', 2, 'wifi', 52, 'open'),
  (3, 'Broken chair', 1, 'furniture', 5, 'done'), (4, 'No hot water', 3, 'water', 48, 'open'),
  (5, 'Wi-Fi is slow', 1, 'wifi', 24, 'done'), (6, 'Water on the floor', 3, 'water', 70, 'open'),
  (7, 'Light is broken', 3, 'electric', NULL, 'done'), (8, 'Loud music', NULL, 'other', 3, 'open');
INSERT INTO visits (id, ticket_id, worker, cost) VALUES
  (1, 1, 'Kumar', 250), (2, 1, 'Kumar', 400), (3, 4, 'Kumar', 500), (4, 5, 'Devi', 300), (5, 6, 'Kumar', 250), (6, 6, 'Devi', 100);
