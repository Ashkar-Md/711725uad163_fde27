CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT NOT NULL, town TEXT NOT NULL);
CREATE TABLE orders (id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL, item TEXT NOT NULL, amount INTEGER NOT NULL);
INSERT INTO customers (id, name, town) VALUES (1, 'Asha', 'Salem'), (2, 'Ravi', 'Erode'), (3, 'Meena', 'Salem'), (4, 'John', 'Erode');
INSERT INTO orders (id, customer_id, item, amount) VALUES (1, 1, 'rice', 300), (2, 1, 'oil', 200), (3, 2, 'rice', 150), (4, 3, 'tea', 90), (5, 1, 'tea', 100);
