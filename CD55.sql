-- Create database and schema based on the two images (Library)
CREATE DATABASE IF NOT EXISTS library_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE library_db;
-- drop database library_db;
-- PUBLISHER table
CREATE TABLE IF NOT EXISTS publisher (
  name VARCHAR(100) PRIMARY KEY,
  address VARCHAR(255),
  phone VARCHAR(50)
) ENGINE=InnoDB;

-- BOOK table
CREATE TABLE IF NOT EXISTS book (
  bookid VARCHAR(30) PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  publishername VARCHAR(100),
  FOREIGN KEY (publishername) REFERENCES publisher(name) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- BOOK_AUTHORS (many authors allowed per book)
CREATE TABLE IF NOT EXISTS book_authors (
  bookid VARCHAR(30),
  authorname VARCHAR(255),
  PRIMARY KEY (bookid, authorname),
  FOREIGN KEY (bookid) REFERENCES book(bookid) ON DELETE CASCADE
) ENGINE=InnoDB;

-- LIBRARY_BRANCH
CREATE TABLE IF NOT EXISTS library_branch (
  branchid INT PRIMARY KEY,
  branchname VARCHAR(255),
  address VARCHAR(255)
) ENGINE=InnoDB;

-- BOOK_COPIES: inventory per branch
CREATE TABLE IF NOT EXISTS book_copies (
  bookid VARCHAR(30),
  branchid INT,
  no_of_copies INT NOT NULL DEFAULT 0,
  PRIMARY KEY (bookid, branchid),
  FOREIGN KEY (bookid) REFERENCES book(bookid) ON DELETE CASCADE,
  FOREIGN KEY (branchid) REFERENCES library_branch(branchid) ON DELETE CASCADE
) ENGINE=InnoDB;

-- BORROWER
CREATE TABLE IF NOT EXISTS borrower (
  cardno INT PRIMARY KEY,
  name VARCHAR(255),
  address VARCHAR(255),
  phone VARCHAR(50)
) ENGINE=InnoDB;

-- BOOK_LOAN: records of loans. Added DateIn (nullable) to mark returned books.
CREATE TABLE IF NOT EXISTS book_loan (
  bookid VARCHAR(30),
  branchid INT,
  cardno INT,
  dateout DATE,
  duedate DATE,
  PRIMARY KEY (bookid, branchid, cardno, dateout),
  FOREIGN KEY (bookid) REFERENCES book(bookid) ON DELETE CASCADE,
  FOREIGN KEY (branchid) REFERENCES library_branch(branchid) ON DELETE CASCADE,
  FOREIGN KEY (cardno) REFERENCES borrower(cardno) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Insert sample publishers (from image)
INSERT INTO publisher (name, address, phone) VALUES
  ('PHI', '20 Delhi Super Market', '01715-456478'),
  ('Tata', 'North Kolkata', '0156-2345445'),
  ('Galgotia', 'Mumbai', '0192-203490');

-- Insert sample books (from image)
INSERT INTO book (bookid, title, publishername) VALUES
  ('100.001cn', 'Computer Network', 'PHI'),
  ('100.002dsc', 'Database System', 'Tata'),
  ('100.003ds', 'Digital System', 'PHI'),
  ('100.004db', 'DBMS', 'PHI'),
  ('100.005ora', 'Oracle 2000', 'Galgotia');

-- Insert sample authors (from image)
INSERT INTO book_authors (bookid, authorname) VALUES
  ('100.001cn', 'A S Tanenbaum'),
  ('100.002dsc', 'Silberschatz'),
  ('100.003ds', 'Ronald J Tocci'),
  ('100.004db', 'Ivan Bayross'),
  ('100.005ora', 'Ivan Bayross');

-- Insert branches (from image)
INSERT INTO library_branch (branchid, branchname, address) VALUES
  (1001, 'CSE Seminar Library', 'Rajshahi'),
  (1002, 'RU Central Library', 'Rajshahi'),
  (1003, 'DU Central Library', 'Dhaka');

-- Insert book copies per branch (from image)
INSERT INTO book_copies (bookid, branchid, no_of_copies) VALUES
  ('100.001cn', 1001, 2),
  ('100.001cn', 1002, 4),
  ('100.002dsc', 1001, 5),
  ('100.002dsc', 1002, 3),
  ('100.003ds', 1001, 4),
  ('100.003ds', 1002, 1),
  ('100.004db', 1001, 2),
  ('100.004db', 1002, 2),
  ('100.005ora', 1001, 7),
  ('100.005ora', 1002, 7);

-- Insert borrowers (from image)
INSERT INTO borrower (cardno, name, address, phone) VALUES
  (10001, 'Saidur', 'CSE', '01714-400567'),
  (10002, 'Rafid', 'PHYSICS', '0194-300456'),
  (10003, 'Masud', 'CSE', '0156-345678'),
  (10004, 'Nobir', 'ICT', '01199-203456');

-- Insert book loans (from image). The format used: YYYY-MM-DD
INSERT INTO book_loan (bookid, branchid, cardno, dateout, duedate) VALUES
  ('100.001cn', 1001, 10001, '2015-01-15', '2015-02-15'),
  ('100.001cn', 1002, 10002, '2015-01-25', '2015-02-25'),
  ('100.002dsc', 1002, 10002, '2015-02-20', '2015-03-20'),
  ('100.003ds', 1001, 10001, '2015-03-15', '2015-04-15'),
  ('100.003ds', 1002, 10001, '2015-06-07', '2015-07-07'),
  ('100.003ds', 1003, 10002, '2015-10-15', '2015-11-15'),
  ('100.004db', 1001, 10003, '2015-10-25', '2015-11-25'),
  ('100.005ora', 1002, 10003, '2015-11-15', '2015-12-15'),
  ('100.005ora', 1001, 10001, '2015-12-22', '2016-01-22'),
  ('100.005ora', 1002, 10002, '2015-12-25', '2016-01-25');

Show tables;

-- Query 1
select sum(bc.no_of_copies )
 from book b
 join Book_Copies bc
 on b.bookid = bc.bookid
 join Library_Branch lb
 on bc.branchid = lb.branchid
 where b.title = "DBMS" and lb.BranchName = "CSE Seminar Library";

-- Query 2

select BranchName,  sum(bc.no_of_copies )
 from book b
 join Book_Copies bc
 on b.bookid = bc.bookid
 join Library_Branch lb
 on bc.branchid = lb.branchid
 where b.title = "DBMS"
group by (BranchName);

-- Query 3

select b.name
from Borrower b 
left join Book_Loan bl
on b.cardno = bl.cardno 
where bl.cardno is null;

select b.* ,bl.*
from Borrower b 
left join Book_Loan bl
on b.cardno = bl.cardno ;
-- where bl.cardno is null;

-- Query 4
select b.title , bo.name,bo.address 
from book b 
join book_loan bl
on b.bookid = bl.bookid
join Library_branch lb
on bl.branchid = lb.branchid
join borrower bo
on bo.cardno = bl.cardno 
where lb.branchname = "CSE Seminar Library" and 
bl.duedate = curdate();

-- Query 5
select branchname,count(bl.bookid) 
from library_branch lb
join book_loan bl
on lb.branchid=bl.branchid
group by(lb.branchname);



