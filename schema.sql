CREATE TABLE customers(id INTEGER PRIMARY KEY,name TEXT NOT NULL);
CREATE TABLE products(id INTEGER PRIMARY KEY,name TEXT NOT NULL,price_cents INTEGER CHECK(price_cents>=0));
CREATE TABLE orders(id INTEGER PRIMARY KEY,customer_id INTEGER NOT NULL REFERENCES customers(id));
CREATE TABLE order_items(order_id INTEGER REFERENCES orders(id),product_id INTEGER REFERENCES products(id),qty INTEGER CHECK(qty>0),PRIMARY KEY(order_id,product_id));
INSERT INTO customers VALUES(1,'Asha'),(2,'Ravi'),(3,'Neha');
INSERT INTO products VALUES(1,'Notebook',200),(2,'Pen',100);
INSERT INTO orders VALUES(1,1),(2,2);
INSERT INTO order_items VALUES(1,1,3),(1,2,2),(2,2,5);
