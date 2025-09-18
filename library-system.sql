-- STEP-1--
-- 1. Create the database

create database library_db;
Use library_db;

-- STEP-2 (Table Creation)--
-- Create the books table--

CREATE TABLE books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,		 		-- Unique ID auto-generated for each book
  title VARCHAR(150) NOT NULL,							-- Book title (mandatory)
  author VARCHAR(100),									-- Author name
  genre VARCHAR(50),									-- Genre (e.g., Fiction, Classic)
  isbn VARCHAR(20) UNIQUE,						 		-- ISBN is unique for every book edition
  copies_available INT DEFAULT 1
);

select * from books;

-- Create the members table--

 CREATE TABLE members (
  member_id INT AUTO_INCREMENT PRIMARY KEY,						-- Unique ID for each library member
  name VARCHAR(100) NOT NULL,									-- Member name (mandatory)
  email VARCHAR(100),											-- Email (optional)
  phone VARCHAR(15),											-- Phone number (optional)
  join_date DATE DEFAULT '2025-06-22'							-- Join date; default to 2025-06-22 if not given
);

select * from members;
  
  -- Create the borrowed table
CREATE TABLE  borrowed_books (										
  issue_id INT AUTO_INCREMENT PRIMARY KEY,						-- Unique ID for each book issue transaction
  member_id INT,												-- Member who borrowed the book
  book_id INT,													-- Book that was borrowed
  issue_date DATE NOT NULL,										-- Date book was issued
  due_date DATE NOT NULL,										-- Due date to return the book
  return_date DATE,												-- Date book was actually returned (can be NULL)
  FOREIGN KEY (member_id) REFERENCES members(member_id),		-- Link to members table
  FOREIGN KEY (book_id) REFERENCES books(book_id)				-- Link to books table
);

select * from borrowed_books;

-- STEP-3 (Inserting Meaningful Values)--
-- Imsert value for members table--

INSERT INTO members (name, email, phone) VALUES
('Ram Kumar', 'ram.kumar@example.com', '9876543210'),
('Sita Devi', 'sita.devi@example.com', '8765432109'),
('John Doe', 'john.doe@example.com', '7654321098'),
('Ayesha Khan', 'ayesha.khan@example.com', '9988776655'),
('Vikram Patel', 'vikram.patel@example.com', '8899776655'),
('Priya Sharma', 'priya.sharma@example.com', '7788665544'),
('Ravi Verma', 'ravi.verma@example.com', '6677554433'),
('Anjali Singh', 'anjali.singh@example.com', '5566443322'),
('David Miller', 'david.miller@example.com', '4455332211'),
('Lakshmi Rao', 'lakshmi.rao@example.com', '3344221100');

select * from members;

-- Imsert value for books table --

INSERT INTO books (title, author, genre, isbn, copies_available) VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', '9780061122415', 3),
('Wings of Fire', 'A P J Abdul Kalam', 'Autobiography', '9788173711466', 2),
('Introduction to SQL', 'John Smith', 'Technology', '9781234567890', 5),
('Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', 'Fantasy', '9780439708180', 4),
('To Kill a Mockingbird', 'Harper Lee', 'Classic', '9780060935467', 3),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', '9780743273565', 2),
('Pride and Prejudice', 'Jane Austen', 'Romance', '9780141439518', 2),
('The Lean Startup', 'Eric Ries', 'Business', '9780307887894', 3),
('Clean Code', 'Robert C. Martin', 'Technology', '9780132350884', 4),
('The Power of Habit', 'Charles Duhigg', 'Self-help', '9780812981605', 3);

select * from books;


-- Imsert value for issued table --

INSERT INTO  borrowed_books (member_id, book_id, issue_date, due_date) VALUES
(1, 1, '2025-06-01', '2025-06-11'),
(2, 2, '2025-06-03', '2025-06-13'),
(3, 3, '2025-06-05', '2025-06-15'),
(4, 1, '2025-06-07', '2025-06-17'),
(5, 2, '2025-06-09', '2025-06-19'),
(6, 3, '2025-06-11', '2025-06-21'),
(7, 1, '2025-06-12', '2025-06-22'),
(8, 2, '2025-06-13', '2025-06-23'),
(9, 3, '2025-06-14', '2025-06-24'),
(10, 1, '2025-06-15', '2025-06-25');

select * from borrowed_books;

-- STEP-4 (Update Operation)--

UPDATE issued_books
SET return_date = '2025-06-20'
WHERE issue_id = 1;


-- STEP-5 (Aggregate Function Queries)--
-- count (Total Members) --

select count(*) as total_members
from members;

-- sum ( Total Books in Stock)--
 SELECT SUM(copies_available) AS total_stock FROM books;
 
-- avg --
select avg(copies_available) as avg_copies from books;

-- min --
select min(copies_available) as min_copies from books
WHERE copies_available > 01;

-- max --
select max(copies_available) as max_copies from books;

select books,count(copies_available)as copies_count
from books
where books>700
group by books
order by books desc;

SELECT author, SUM(copies_available) AS total_copies
FROM books
GROUP BY author
HAVING SUM(copies_available) > 1;

 SELECT join_date, COUNT(*) AS total_members
FROM members
GROUP BY join_date
HAVING COUNT(*) < 2; 

-- 7.Enhancement Queries --
select * from borrowed_books
join books
on borrowed_books.book_id = books.book_id;

select * from borrowed_books 
join members 
on borrowed_books.member_id = members.member_id;

select  borrowed_books.issue_id ,
borrowed_books.member_id ,
borrowed_books.book_id , 
books.book_id,books.isbn 
from
borrowed_books 
join books
on borrowed_books.book_id =  books.book_id;

SELECT 
  m.member_id, 
  m.name, 
  m.phone, 
  bb.book_id, 
  bb.issue_date, 
  bb.due_date
FROM 
  borrowed_books AS bb
INNER JOIN 
  members AS m
ON 
  bb.member_id = m.member_id;






 
 





