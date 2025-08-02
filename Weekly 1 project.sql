
-- Project 1: Online Bookstore Inventory & Sales Analysis
create database weekly_task_q1;
use weekly_task_q1;
CREATE TABLE books(book_id INT, title VARCHAR(100), genre VARCHAR(50), author_id INT, price DECIMAL(10,2));
CREATE TABLE authors(author_id INT, name VARCHAR(100));
CREATE TABLE customers(customer_id INT, name VARCHAR(100));
CREATE TABLE orders(order_id INT, customer_id INT, book_id INT, order_date DATE, quantity INT, format VARCHAR(10));

INSERT INTO authors VALUES(1,'A1'),(2,'A2');
INSERT INTO books VALUES(1,'B1','Fiction',1,10.00),(2,'B2','Non‑Fiction',2,15.00);
INSERT INTO customers VALUES(1,'C1'),(2,'C2');
INSERT INTO orders VALUES(1,1,1,'2025‑01‑10',2,'physical'),(2,2,2,'2025‑02‑15',1,'ebook');

SELECT * FROM books WHERE genre='Fiction';
SELECT b.title,a.name, o.quantity* b.price AS revenue FROM books b JOIN authors a ON b.author_id=a.author_id JOIN orders o ON b.book_id=o.book_id;
SELECT a.name, SUM(o.quantity*b.price) AS total_sales, AVG(o.quantity*b.price) AS avg_sales FROM authors a JOIN books b ON a.author_id=b.author_id JOIN orders o ON b.book_id=o.book_id GROUP BY a.name;
SELECT DISTINCT title FROM books;
SELECT * FROM orders WHERE order_date BETWEEN '2025‑01‑01' AND '2025‑12‑31';
SELECT * FROM books b WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.book_id=b.book_id);
SELECT title, CASE WHEN SUM(o.quantity*b.price)<50 THEN 'Low' WHEN SUM(o.quantity*b.price)<100 THEN 'Medium' ELSE 'High' END AS performance FROM books b LEFT JOIN orders o ON b.book_id=o.book_id GROUP BY b.title;
SELECT a.name, SUM(o.quantity*b.price) AS revenue FROM authors a JOIN books b ON a.author_id=b.author_id JOIN orders o ON b.book_id=o.book_id ORDER BY revenue DESC, a.name;
SELECT * FROM orders WHERE format='physical' UNION SELECT * FROM orders WHERE format='ebook';

-- Project 2: Movie Rental Store Management
create database weekly_task_q2;
use weekly_task_q2;
CREATE TABLE movies(movie_id INT, title VARCHAR(100), genre_id INT);
CREATE TABLE genres(genre_id INT, name VARCHAR(50));
CREATE TABLE customers(customer_id INT, name VARCHAR(100));
CREATE TABLE rentals(rental_id INT, movie_id INT, customer_id INT, rental_date DATE, return_date DATE, price DECIMAL(10,2));

INSERT INTO genres VALUES(1,'G1');
INSERT INTO movies VALUES(1,'MovieA',1),(2,'MovieB',1);
INSERT INTO customers VALUES(1,'Cust1'),(2,'Cust2');
INSERT INTO rentals VALUES(1,1,1,'2025‑03‑01','2025‑03‑05',5.00),(2,1,2,'2025‑03‑02',NULL,5.00),(3,2,1,'2025‑03‑03','2025‑03‑10',7.00);

SELECT movie_id,title, genre_id, COUNT(*) AS cnt FROM rentals GROUP BY movie_id ORDER BY cnt DESC LIMIT 3;
SELECT * FROM movies WHERE title LIKE '%Movie%';
SELECT g.name, SUM(r.price) AS revenue FROM rentals r JOIN movies m ON r.movie_id=m.movie_id JOIN genres g ON m.genre_id=g.genre_id GROUP BY g.name;
SELECT * FROM rentals WHERE return_date IS NULL;
SELECT rental_id, CASE WHEN return_date>DATE_ADD(rental_date, INTERVAL 7 DAY) THEN 'Late' ELSE 'On time' END AS status FROM rentals;
CREATE TABLE purchases(purchase_id INT, movie_id INT, customer_id INT, purchase_date DATE, price DECIMAL(10,2));
INSERT INTO purchases VALUES(1,2,1,'2025‑03‑04',10.00);
SELECT * FROM rentals UNION ALL SELECT * FROM purchases;
SELECT r.*, c.name FROM rentals r JOIN customers c ON r.customer_id=c.customer_id;

-- Project 3: Hospital Patient Visit Tracker
create database weekly_task_q3;
use weekly_task_q3;
CREATE TABLE patients(patient_id INT, name VARCHAR(100));
CREATE TABLE doctors(doctor_id INT, name VARCHAR(100), dept_id INT);
CREATE TABLE departments(dept_id INT, name VARCHAR(50));
CREATE TABLE appointments(app_id INT, patient_id INT, doctor_id INT, appt_date DATE, type VARCHAR(10));

INSERT INTO departments VALUES(1,'D1');
INSERT INTO doctors VALUES(1,'Dr1',1);
INSERT INTO patients VALUES(1,'P1'),(2,'P2');
INSERT INTO appointments VALUES(1,1,1,'2025‑04‑01','routine');

SELECT p.*,a.appt_date FROM patients p LEFT JOIN appointments a ON p.patient_id=a.patient_id;
SELECT * FROM appointments WHERE appt_date BETWEEN '2025‑04‑01' AND '2025‑04‑30';
SELECT d.name, COUNT(*) AS visits FROM appointments a JOIN doctors doc ON a.doctor_id=doc.doctor_id JOIN departments d ON doc.dept_id=d.dept_id GROUP BY d.name;
SELECT a.patient_id, doc.doctor_id, a.appt_date FROM appointments a FULL OUTER JOIN doctors doc ON a.doctor_id=doc.doctor_id;
SELECT day, COUNT(*) AS cnt FROM (SELECT appt_date as day FROM appointments) AS daily GROUP BY day;
SELECT appt_date, CASE WHEN type='emergency' THEN 'Emergency' ELSE 'Routine' END AS category FROM appointments;
CREATE TABLE emergency_visits AS SELECT * FROM appointments WHERE type='emergency';
CREATE TABLE routine_visits AS SELECT * FROM appointments WHERE type='routine';
SELECT * FROM routine_visits UNION SELECT * FROM emergency_visits;

-- Project 4: Online Course Platform
create database weekly_task_q4;
use weekly_task_q4;
CREATE TABLE students(student_id INT, name VARCHAR(100));
CREATE TABLE courses(course_id INT, name VARCHAR(100));
CREATE TABLE enrollments(student_id INT, course_id INT);
CREATE TABLE grades(student_id INT, course_id INT, score INT);

INSERT INTO courses VALUES(1,'C‑SQL'),(2,'C‑Python');
INSERT INTO students VALUES(1,'S1'),(2,'S2');
INSERT INTO enrollments VALUES(1,1),(2,2);
INSERT INTO grades VALUES(1,1,95),(2,2,80);

SELECT * FROM students WHERE student_id IN (SELECT student_id FROM enrollments JOIN courses c ON enrollments.course_id=c.course_id WHERE c.name='C‑SQL');
SELECT s.name, g.score FROM students s JOIN enrollments e ON s.student_id=e.student_id JOIN grades g ON e.student_id=g.student_id AND e.course_id=g.course_id;
SELECT student_id, CASE WHEN score>=90 THEN 'A' WHEN score>=80 THEN 'B' ELSE 'C' END AS grade FROM grades;
SELECT course_id, AVG(score) AS avg_score FROM grades GROUP BY course_id;
SELECT course_id, COUNT(*) AS cnt FROM enrollments GROUP BY course_id HAVING COUNT(*)>50;
SELECT * FROM students WHERE student_id IN (SELECT student_id FROM enrollments WHERE course_id IN (1,2));
SELECT g1.student_id FROM grades g1 WHERE score=(SELECT MAX(score) FROM grades g2 WHERE g2.course_id=g1.course_id);

-- Project 5: Employee Performance Review System
create database weekly_task_q5;
use weekly_task_q5;
CREATE TABLE employees(emp_id INT, name VARCHAR(100), manager_id INT, dept_id INT);
CREATE TABLE reviews(review_id INT, emp_id INT, score DECIMAL(5,2), review_date DATE);
CREATE TABLE departments2(dept_id INT, name VARCHAR(50));

INSERT INTO departments2 VALUES(1,'HR');
INSERT INTO employees VALUES(1,'E1',NULL,1),(2,'E2',1,1);
INSERT INTO reviews VALUES(1,1,4.5,'2025‑05‑01'),(2,2,3.8,'2025‑05‑02');

SELECT e1.name AS emp, e2.name AS manager FROM employees e1 JOIN employees e2 ON e1.manager_id=e2.emp_id;
SELECT dept_id, AVG(score) AS avg_score FROM reviews r JOIN employees e ON r.emp_id=e.emp_id GROUP BY dept_id;
SELECT review_id, CASE WHEN score>=4 THEN 'Excellent' WHEN score>=3 THEN 'Good' ELSE 'Average' END AS rating FROM reviews;
SELECT emp_id, score, review_date FROM reviews WHERE review_date IS NOT NULL;
SELECT e.emp_id, (SELECT MAX(score) FROM reviews r WHERE r.emp_id=e.emp_id) AS latest_score FROM employees e;
SELECT * FROM reviews r JOIN employees e ON r.emp_id=e.emp_id ORDER BY r.score DESC, e.dept_id;

-- Project 6: Restaurant Order Management
create database weekly_task_q6;
use weekly_task_q6;
CREATE TABLE menu_items(item_id INT, name VARCHAR(100), price DECIMAL(8,2));
CREATE TABLE staff(staff_id INT, name VARCHAR(100));
CREATE TABLE customers2(customer_id INT, name VARCHAR(100));
CREATE TABLE orders2(order_id INT, customer_id INT, staff_id INT, order_date DATE);
CREATE TABLE order_items2(order_id INT, item_id INT, quantity INT);

INSERT INTO menu_items VALUES(1,'Pizza Margherita',8.00),(2,'Burrito',6.00);
INSERT INTO staff VALUES(1,'Waiter1');
INSERT INTO customers2 VALUES(1,'Cust1');
INSERT INTO orders2 VALUES(1,1,1,'2025‑06‑01');
INSERT INTO order_items2 VALUES(1,1,2);

SELECT o.order_id,c.name,s.name,oi.quantity*mi.price AS amount FROM orders2 o JOIN customers2 c ON o.customer_id=c.customer_id JOIN staff s ON o.staff_id=s.staff_id JOIN order_items2 oi ON o.order_id=oi.order_id JOIN menu_items mi ON oi.item_id=mi.item_id;
SELECT * FROM menu_items WHERE name LIKE '%Pizza%';
SELECT staff_id, COUNT(*) AS total_orders FROM orders2 GROUP BY staff_id;
SELECT * FROM orders2 o JOIN customers2 c ON o.customer_id=c.customer_id ORDER BY amount DESC, c.name;
SELECT customer_id, CASE WHEN COUNT(*)>1 THEN 'Returning' ELSE 'New' END AS cust_type FROM orders2 GROUP BY customer_id;
SELECT * FROM customers2 WHERE customer_id IN (SELECT customer_id FROM orders2 GROUP BY customer_id HAVING COUNT(*)>5);
SELECT * FROM dine_in_orders UNION SELECT * FROM delivery_orders;

-- Project 7: Online Gadget Store
create database weekly_task_q7;
use weekly_task_q7;
CREATE TABLE products2(prod_id INT, name VARCHAR(100), category_id INT, price DECIMAL(10,2));
CREATE TABLE categories(cat_id INT, name VARCHAR(50));
CREATE TABLE customers3(customer_id INT, location VARCHAR(100));
CREATE TABLE orders3(order_id INT, customer_id INT, prod_id INT, order_date DATE);

INSERT INTO categories VALUES(1,'Accessories'),(2,'Devices');
INSERT INTO products2 VALUES(1,'Gadget1',2,200.00),(2,'Accessory1',1,20.00);
INSERT INTO customers3 VALUES(1,'Loc1'),(2,'Loc2');
INSERT INTO orders3 VALUES(1,1,1,'2025‑07‑01'),(2,2,2,'2025‑07‑02');

SELECT DISTINCT location FROM customers3;
SELECT * FROM orders3 WHERE order_date BETWEEN '2025‑07‑01' AND '2025‑07‑31';
SELECT * FROM customers3 WHERE customer_id NOT IN (SELECT customer_id FROM orders3 JOIN products2 pr ON orders3.prod_id=pr.prod_id WHERE pr.category_id=1);
SELECT MAX(order_id), MIN(order_id) FROM orders3;
SELECT p.name, COUNT(*) AS cnt FROM products2 p JOIN orders3 o ON p.prod_id=o.prod_id GROUP BY p.name ORDER BY cnt DESC;
SELECT customer_id, CASE WHEN SUM(pr.price)>500 THEN 'VIP' ELSE 'Regular' END AS cust_status FROM orders3 o JOIN products2 pr ON o.prod_id=pr.prod_id GROUP BY o.customer_id;

-- Project 8: University Course Enrollment Dashboard
create database weekly_task_q8;
use weekly_task_q8;
CREATE TABLE departments3(dept_id INT, name VARCHAR(100));
CREATE TABLE students2(student_id INT, name VARCHAR(100), dept_id INT);
CREATE TABLE courses2(course_id INT, name VARCHAR(100), code VARCHAR(10));
CREATE TABLE enrollments2(student_id INT, course_id INT, status VARCHAR(10));

INSERT INTO departments3 VALUES(1,'D1');
INSERT INTO courses2 VALUES(1,'Python', 'PY'),(2,'SQL','SQ');
INSERT INTO students2 VALUES(1,'S1',1),(2,'S2',1);
INSERT INTO enrollments2 VALUES(1,1,'completed'),(2,2,'completed');

SELECT course_id, COUNT(*) AS enroll_count FROM enrollments2 GROUP BY course_id;
SELECT highest.course_id FROM (SELECT course_id, SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) AS completed, COUNT(*) AS total FROM enrollments2 GROUP BY course_id) AS highest WHERE completed<total;
SELECT s.* FROM students2 s LEFT JOIN enrollments2 e ON s.student_id=e.student_id WHERE e.course_id IS NULL;
SELECT student_id, CASE WHEN status='completed' THEN 'Pass' ELSE 'Fail' END AS grade FROM enrollments2;
SELECT * FROM students2 WHERE student_id IN (SELECT student_id FROM enrollments2 WHERE course_id IN (1,2));
SELECT student_id FROM (SELECT DISTINCT student_id, course_id FROM enrollments2 WHERE course_id=1) AS t1 INTERSECT SELECT student_id FROM (SELECT DISTINCT student_id, course_id FROM enrollments2 WHERE course_id=2) AS t2;

-- Project 9: Music Streaming Service
create database weekly_task_q9;
use weekly_task_q9;
CREATE TABLE songs(song_id INT, title VARCHAR(100), artist_id INT);
CREATE TABLE artists(artist_id INT, name VARCHAR(100));
CREATE TABLE users(user_id INT, name VARCHAR(100));
CREATE TABLE play_history(user_id INT, song_id INT);

INSERT INTO artists VALUES(1,'Art1');
INSERT INTO songs VALUES(1,'LoveSong',1),(2,'Other',1);
INSERT INTO users VALUES(1,'U1');
INSERT INTO play_history VALUES(1,1),(1,1),(1,2),(1,1);

SELECT u.name, s.title FROM users u JOIN play_history ph ON u.user_id=ph.user_id JOIN songs s ON ph.song_id=s.song_id;
SELECT s.title, COUNT(*) AS plays FROM play_history ph JOIN songs s ON ph.song_id=s.song_id GROUP BY s.title ORDER BY plays DESC;
SELECT a.name, COUNT(*) AS plays FROM play_history ph JOIN songs s ON ph.song_id=s.song_id JOIN artists a ON s.artist_id=a.artist_id GROUP BY a.name ORDER BY plays DESC;
SELECT user_id FROM (SELECT user_id, COUNT(*) AS cnt FROM play_history WHERE artist_id=1 GROUP BY user_id) AS tmp WHERE cnt>10;
SELECT user_id, CASE WHEN COUNT(*)<10 THEN 'Light' WHEN COUNT(*)<50 THEN 'Moderate' ELSE 'Heavy' END AS listen_type FROM play_history GROUP BY user_id;
SELECT * FROM songs WHERE title LIKE '%Love%';

-- Project 10: Bank Transactions and Customer Profiles
create database weekly_task_q10;
use weekly_task_q10;
CREATE TABLE customers4(cust_id INT, name VARCHAR(100));
CREATE TABLE accounts(acc_id INT, cust_id INT, balance DECIMAL(12,2));
CREATE TABLE transactions(txn_id INT, acc_id INT, txn_date DATE, amount DECIMAL(10,2), type VARCHAR(10));

INSERT INTO customers4 VALUES(1,'C1');
INSERT INTO accounts VALUES(1,1,1000.00),(2,1,0.00);
INSERT INTO transactions VALUES(1,1,'2025‑08‑01',500.00,'deposit');

SELECT cust_id,name,balance FROM customers4 c JOIN accounts a ON c.cust_id=a.cust_id;
SELECT acc_id FROM accounts a LEFT JOIN transactions t ON a.acc_id=t.acc_id WHERE t.txn_id IS NULL;
SELECT c.cust_id, SUM(CASE WHEN t.type='deposit' THEN t.amount ELSE 0 END) AS total_deposits FROM customers4 c JOIN accounts a ON c.cust_id=a.cust_id JOIN transactions t ON a.acc_id=t.acc_id GROUP BY c.cust_id;
SELECT acc_id, CASE WHEN balance<0 THEN 'High Risk' WHEN balance<100 THEN 'Medium Risk' ELSE 'Low Risk' END AS risk_level FROM accounts;
SELECT day, SUM(amount) AS daily_change FROM (SELECT acc_id, CAST(txn_date AS DATE) AS day, SUM(amount) AS amount FROM transactions GROUP BY acc_id,txn_date) AS d2 GROUP BY day;
SELECT * FROM savings_stmt UNION ALL SELECT * FROM current_stmt;
