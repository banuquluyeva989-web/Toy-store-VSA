CREATE DATABASE IF NOT EXISTS toy_store;
USE toy_store;

-- Kateqoriyalar cədvəli
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- Oyuncaqlar cədvəli
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Satışlar cədvəli
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    sale_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Oyuncaq kateqoriyaları
INSERT INTO categories (category_id, category_name) VALUES
(1, 'Educational'),
(2, 'Dolls'),
(3, 'Vehicles'),
(4, 'Building Sets'),
(5, 'Outdoor Toys'),
(6, 'Soft Toys');

-- Məhsullar və anbar qalığı
INSERT INTO products (product_id, product_name, category_id, price, stock) VALUES
(1, 'Alphabet Puzzle', 1, 18.50, 24),
(2, 'Number Learning Cards', 1, 9.90, 40),
(3, 'Science Experiment Kit', 1, 32.00, 12),
(4, 'Wooden Shape Sorter', 1, 21.50, 18),
(5, 'Princess Doll', 2, 27.90, 15),
(6, 'Baby Doll', 2, 34.50, 10),
(7, 'Doll House', 2, 65.00, 6),
(8, 'Toy Car Set', 3, 16.00, 30),
(9, 'Remote Control Car', 3, 49.90, 8),
(10, 'Toy Train', 3, 38.00, 11),
(11, 'Building Blocks 100', 4, 29.90, 20),
(12, 'Magnetic Tiles', 4, 42.00, 14),
(13, 'Mini Building Bricks', 4, 19.50, 25),
(14, 'Football', 5, 14.00, 22),
(15, 'Kids Scooter', 5, 79.00, 5),
(16, 'Flying Disc', 5, 7.50, 35),
(17, 'Teddy Bear', 6, 24.00, 17),
(18, 'Bunny Plush Toy', 6, 19.00, 21),
(19, 'Dinosaur Plush Toy', 6, 22.50, 13),
(20, 'Panda Plush Toy', 6, 26.00, 9);

-- Satış məlumatları
INSERT INTO sales (sale_id, product_id, quantity, sale_date, payment_method) VALUES
(1, 1, 2, '2026-01-05', 'Cash'),
(2, 8, 3, '2026-01-07', 'Card'),
(3, 17, 1, '2026-01-10', 'Cash'),
(4, 5, 2, '2026-01-15', 'Card'),
(5, 11, 1, '2026-01-20', 'Online'),
(6, 2, 4, '2026-02-02', 'Cash'),
(7, 9, 1, '2026-02-05', 'Card'),
(8, 14, 2, '2026-02-09', 'Online'),
(9, 18, 2, '2026-02-12', 'Cash'),
(10, 3, 1, '2026-02-18', 'Card'),
(11, 12, 2, '2026-03-03', 'Online'),
(12, 6, 1, '2026-03-06', 'Cash'),
(13, 8, 2, '2026-03-11', 'Card'),
(14, 16, 5, '2026-03-14', 'Cash'),
(15, 19, 1, '2026-03-19', 'Online'),
(16, 7, 1, '2026-04-01', 'Card'),
(17, 13, 3, '2026-04-04', 'Cash'),
(18, 1, 1, '2026-04-10', 'Online'),
(19, 10, 2, '2026-04-15', 'Card'),
(20, 15, 1, '2026-04-22', 'Online'),
(21, 4, 2, '2026-05-02', 'Cash'),
(22, 11, 2, '2026-05-07', 'Card'),
(23, 17, 3, '2026-05-12', 'Online'),
(24, 5, 1, '2026-05-18', 'Cash'),
(25, 20, 2, '2026-05-25', 'Card'),
(26, 2, 3, '2026-06-03', 'Online'),
(27, 9, 1, '2026-06-08', 'Card'),
(28, 14, 4, '2026-06-14', 'Cash'),
(29, 12, 1, '2026-06-20', 'Online'),
(30, 18, 2, '2026-06-27', 'Card');

-- 1. Ümumi məhsul, satış və satılan oyuncaq sayı
SELECT
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT COUNT(*) FROM sales) AS total_sales,
    (SELECT SUM(quantity) FROM sales) AS toys_sold;

-- 2. Kateqoriyalar üzrə məhsul sayı
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name
ORDER BY product_count DESC;

-- 3. Ən çox satılan oyuncaqlar
SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;

-- 4. Satışların orta, minimum və maksimum məbləği
SELECT
    AVG(p.price * s.quantity) AS average_sale_value,
    MIN(p.price * s.quantity) AS minimum_sale_value,
    MAX(p.price * s.quantity) AS maximum_sale_value
FROM sales s
JOIN products p ON s.product_id = p.product_id;

-- 5. Kateqoriyalar üzrə ümumi gəlir
SELECT c.category_name, SUM(p.price * s.quantity) AS total_revenue
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN sales s ON p.product_id = s.product_id
GROUP BY c.category_name
ORDER BY total_revenue DESC;

-- 6. Tarixlər üzrə satış sayı və gəlir
SELECT sale_date, COUNT(*) AS number_of_sales,
       SUM(p.price * s.quantity) AS daily_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY sale_date
ORDER BY sale_date;

-- 7. Ödəniş üsullarının müqayisəsi
SELECT payment_method, COUNT(*) AS transactions,
       SUM(quantity) AS toys_sold
FROM sales
GROUP BY payment_method
ORDER BY transactions DESC;

-- 8. Qiyməti 20-50 aralığında olan oyuncaqlar
SELECT product_name, price, stock
FROM products
WHERE price BETWEEN 20 AND 50
ORDER BY price;

-- 9. Anbar qalığı az olan məhsullar
SELECT product_name, stock
FROM products
WHERE stock < 10
ORDER BY stock ASC;

-- 10. Orta qiymətdən baha olan oyuncaqlar
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 11. Adında "Toy" və ya "Doll" olan məhsullar
SELECT product_name, price
FROM products
WHERE product_name LIKE '%Toy%'
   OR product_name LIKE '%Doll%'
ORDER BY product_name;

-- 12. Ən azı bir dəfə satılmış fərqli məhsullar
SELECT DISTINCT p.product_name
FROM products p
JOIN sales s ON p.product_id = s.product_id
ORDER BY p.product_name;

-- 13. Hər kateqoriya üzrə orta məhsul qiyməti
SELECT c.category_name, AVG(p.price) AS average_price
FROM categories c
JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name
ORDER BY average_price DESC;

-- 14. Heç satılmamış məhsullar
SELECT product_name, stock
FROM products
WHERE product_id NOT IN (SELECT product_id FROM sales)
ORDER BY product_name;

-- 15. Ən yüksək gəlir gətirən satış sətri
SELECT s.sale_id, p.product_name, s.quantity,
       p.price * s.quantity AS sale_total, s.sale_date
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE p.price * s.quantity = (
    SELECT MAX(p2.price * s2.quantity)
    FROM sales s2
    JOIN products p2 ON s2.product_id = p2.product_id
);
