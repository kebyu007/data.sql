CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);


CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    order_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL
);

--creating users

INSERT INTO users (name, email, created_at) VALUES
('User1','user1@mail.com','2024-01-01'),
('User2','user2@mail.com','2024-01-01'),
('User3','user3@mail.com','2024-01-01'),
('User4','user4@mail.com','2024-01-01'),
('User5','user5@mail.com','2024-01-01'),
('User6','user6@mail.com','2024-01-01'),
('User7','user7@mail.com','2024-01-01'),
('User8','user8@mail.com','2024-01-01'),
('User9','user9@mail.com','2024-01-01'),
('User10','user10@mail.com','2024-01-01'),
('User11','user11@mail.com','2024-01-01'),
('User12','user12@mail.com','2024-01-01'),
('User13','user13@mail.com','2024-01-01'),
('User14','user14@mail.com','2024-01-01'),
('User15','user15@mail.com','2024-01-01'),
('User16','user16@mail.com','2024-01-01'),
('User17','user17@mail.com','2024-01-01'),
('User18','user18@mail.com','2024-01-01'),
('User19','user19@mail.com','2024-01-01'),
('User20','user20@mail.com','2024-01-01'),
('User21','user21@mail.com','2024-01-01'),
('User22','user22@mail.com','2024-01-01'),
('User23','user23@mail.com','2024-01-01'),
('User24','user24@mail.com','2024-01-01'),
('User25','user25@mail.com','2024-01-01'),
('User26','user26@mail.com','2024-01-01'),
('User27','user27@mail.com','2024-01-01'),
('User28','user28@mail.com','2024-01-01'),
('User29','user29@mail.com','2024-01-01'),
('User30','user30@mail.com','2024-01-01'),
('User31','user31@mail.com','2024-01-01'),
('User32','user32@mail.com','2024-01-01'),
('User33','user33@mail.com','2024-01-01'),
('User34','user34@mail.com','2024-01-01'),
('User35','user35@mail.com','2024-01-01'),
('User36','user36@mail.com','2024-01-01'),
('User37','user37@mail.com','2024-01-01'),
('User38','user38@mail.com','2024-01-01'),
('User39','user39@mail.com','2024-01-01'),
('User40','user40@mail.com','2024-01-01'),
('User41','user41@mail.com','2024-01-01'),
('User42','user42@mail.com','2024-01-01'),
('User43','user43@mail.com','2024-01-01'),
('User44','user44@mail.com','2024-01-01'),
('User45','user45@mail.com','2024-01-01'),
('User46','user46@mail.com','2024-01-01'),
('User47','user47@mail.com','2024-01-01'),
('User48','user48@mail.com','2024-01-01'),
('User49','user49@mail.com','2024-01-01'),
('User50','user50@mail.com','2024-01-01');

-- -creating orders
INSERT INTO orders (user_id, order_date, total_amount) VALUES
(1,'2024-02-01',100.00),
(2,'2024-02-01',100.00),
(3,'2024-02-01',100.00),
(4,'2024-02-01',100.00),
(5,'2024-02-01',100.00),
(6,'2024-02-01',100.00),
(7,'2024-02-01',100.00),
(8,'2024-02-01',100.00),
(9,'2024-02-01',100.00),
(10,'2024-02-01',100.00),
(11,'2024-02-01',100.00),
(12,'2024-02-01',100.00),
(13,'2024-02-01',100.00),
(14,'2024-02-01',100.00),
(15,'2024-02-01',100.00),
(16,'2024-02-01',100.00),
(17,'2024-02-01',100.00),
(18,'2024-02-01',100.00),
(19,'2024-02-01',100.00),
(20,'2024-02-01',100.00),
(21,'2024-02-01',100.00),
(22,'2024-02-01',100.00),
(23,'2024-02-01',100.00),
(24,'2024-02-01',100.00),
(25,'2024-02-01',100.00),
(26,'2024-02-01',100.00),
(27,'2024-02-01',100.00),
(28,'2024-02-01',100.00),
(29,'2024-02-01',100.00),
(30,'2024-02-01',100.00),
(31,'2024-02-01',100.00),
(32,'2024-02-01',100.00),
(33,'2024-02-01',100.00),
(34,'2024-02-01',100.00),
(35,'2024-02-01',100.00),
(36,'2024-02-01',100.00),
(37,'2024-02-01',100.00),
(38,'2024-02-01',100.00),
(39,'2024-02-01',100.00),
(40,'2024-02-01',100.00),
(41,'2024-02-01',100.00),
(42,'2024-02-01',100.00),
(43,'2024-02-01',100.00),
(44,'2024-02-01',100.00),
(45,'2024-02-01',100.00),
(46,'2024-02-01',100.00),
(47,'2024-02-01',100.00),
(48,'2024-02-01',100.00),
(49,'2024-02-01',100.00),
(50,'2024-02-01',100.00); 
--50 order mavjud soralgan 800taga erishish uchun 16marta foydalanish kerak



-- 1. Har bir user_id uchun barcha buyurtmalarni chiqaradigan SQL soâ€˜rov yozing (JOIN'dan foydalaning)
SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email,
    u.created_at AS user_created,
    o.id AS order_id,
    o.order_date,
    o.total_amount
FROM users u
LEFT JOIN
orders o ON u.id=o.user_id
ORDER BY u.id, o.order_date;


-- 2. Har bir foydalanuvchining jami nechta buyurtma qilganini hisoblang 

SELECT 
    u.id, 
    u.name, 
    COUNT(o.id) AS total_orders
FROM users u
LEFT JOIN orders o 
    ON u.id = o.user_id
GROUP BY u.id, u.name
ORDER BY u.id;

-- 3. Har bir foydalanuvchi uchun eng katta buyurtma summasini chiqaruvchi soâ€˜rov yozing (MAX() dan foydalaning)

SELECT
    u.id,
    u.name,
    u.email,
    MAX(o.total_amount)
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
GROUP BY u.id, u.name, u.email
ORDER BY u.id;

-- 4. Hech qanday buyurtma qilmagan (orders jadvalida yoâ€˜q) foydalanuvchilarni aniqlovchi so'rov yozing (LEFT JOIN)

SELECT
    u.id,
    u.name,
    u.email
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
WHERE o.id IS NULL
ORDER BY u.id;