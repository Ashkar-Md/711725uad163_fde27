CREATE TABLE tickets (
  id INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  hostel TEXT NOT NULL,
  category TEXT,
  hours INTEGER,
  status TEXT NOT NULL
);
INSERT INTO tickets (id, title, hostel, category, hours, status) VALUES
  (1, 'Tap is leaking', 'Lotus', 'water', 30, 'open'),
  (2, 'No Wi-Fi in the hall', 'Jasmine', 'wifi', 52, 'open'),
  (3, 'Broken chair', 'Lotus', 'furniture', 5, 'done'),
  (4, 'No hot water', 'Lily', 'water', 48, 'open'),
  (5, 'Fan is loud', 'Orchid', 'electric', NULL, 'open'),
  (6, 'Wi-Fi is slow', 'Lotus', 'wifi', 24, 'done'),
  (7, 'Water on the floor', 'Lily', 'water', 70, 'open'),
  (8, 'Door is stuck', 'Jasmine', NULL, 12, 'open'),
  (9, 'Light is broken', 'Lily', 'electric', 48, 'done'),
  (10, 'Drain is blocked', 'Orchid', 'water', 9, 'open');
