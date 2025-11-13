CREATE DATABASE library_db;
USE library_db;




-- =========================
-- 1. LIBRARIAN TABLE
-- =========================
CREATE TABLE Librarian (
    Librarian_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    UserName VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Role VARCHAR(50)
);

-- =========================
-- 2. MEMBER TABLE
-- =========================
CREATE TABLE Member (
    Member_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(150),
    DOB DATE,
    Membership_Date DATE
);

-- =========================
-- 3. AUTHOR TABLE
-- =========================
CREATE TABLE Author (
    Author_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100)
);

-- =========================
-- 4. PUBLISHER TABLE
-- =========================
CREATE TABLE Publisher (
    Publisher_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Address VARCHAR(150)
);

-- =========================
-- 5. CATEGORY TABLE
-- =========================
CREATE TABLE Category (
    Category_ID INT AUTO_INCREMENT PRIMARY KEY,
    Category_Name VARCHAR(100)
);

-- =========================
-- 6. BOOK TABLE
-- =========================
CREATE TABLE Book (
    Book_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    ISBN VARCHAR(30) UNIQUE,
    Year YEAR,
    Price DECIMAL(10,2),
    Category_ID INT,
    Publisher_ID INT,
    FOREIGN KEY (Category_ID) REFERENCES Category(Category_ID),
    FOREIGN KEY (Publisher_ID) REFERENCES Publisher(Publisher_ID)
);

-- =========================
-- 7. BOOK_AUTHOR (Bridge Table)
-- =========================
CREATE TABLE Book_Author (
    Book_ID INT,
    Author_ID INT,
    PRIMARY KEY (Book_ID, Author_ID),
    FOREIGN KEY (Book_ID) REFERENCES Book(Book_ID),
    FOREIGN KEY (Author_ID) REFERENCES Author(Author_ID)
);

-- =========================
-- 8. BORROW TABLE
-- =========================
CREATE TABLE Borrow (
    Issue_ID INT AUTO_INCREMENT PRIMARY KEY,
    Member_ID INT,
    Book_ID INT,
    Issue_Date DATE,
    Due_Date DATE,
    Return_Date DATE,
    Handled_By INT,
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    FOREIGN KEY (Book_ID) REFERENCES Book(Book_ID),
    FOREIGN KEY (Handled_By) REFERENCES Librarian(Librarian_ID)
);
