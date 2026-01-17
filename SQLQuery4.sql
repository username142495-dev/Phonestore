SELECT *
FROM phone
WHERE price < 1000 and rating > 3;

SELECT *
FROM customer
JOIN orders ON customer.customer_id = orders.customer_id
JOIN orderdetails ON orders.order_id = orderdetails.order_id
JOIN phone ON orderdetails.phone_id = phone.id
WHERE orders.total_amount > 500;

SELECT *
FROM store
JOIN storeinventory ON store.store_id = storeinventory.store_id
JOIN phone ON storeinventory.phone_id = phone.id
JOIN employee ON store.store_id = employee.store_id
WHERE storeinventory.in_stock > 0;

SELECT *
FROM review
JOIN customer ON review.customer_id = customer.customer_id
JOIN phone ON review.phone_id = phone.id
WHERE review.rating >= 4;

SELECT *
FROM supplier
WHERE name LIKE '%Samsung%';

SELECT *
FROM category
WHERE name = 'Budget';
