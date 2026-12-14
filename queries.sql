-- Order totals
SELECT o.id,SUM(p.price_cents*i.qty) FROM orders o JOIN order_items i ON i.order_id=o.id JOIN products p ON p.id=i.product_id GROUP BY o.id ORDER BY o.id;

-- Customer spend
SELECT c.name,COALESCE(SUM(p.price_cents*i.qty),0) AS spend FROM customers c LEFT JOIN orders o ON o.customer_id=c.id LEFT JOIN order_items i ON i.order_id=o.id LEFT JOIN products p ON p.id=i.product_id GROUP BY c.id ORDER BY spend DESC,c.name;

-- Best-selling products
SELECT p.name,SUM(i.qty) AS units FROM products p JOIN order_items i ON i.product_id=p.id GROUP BY p.id ORDER BY units DESC;
