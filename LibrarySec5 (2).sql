create schema if not exists Library;
use Library;
CREATE TABLE Readers (
    reader_ID INT PRIMARY KEY,
    membership_number INT UNIQUE NOT NULL,
    reader_name VARCHAR(100) NOT NULL,
    fName VARCHAR(100),
    lName VARCHAR(100),
    phone_number VARCHAR(15) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    joining_date DATE NOT NULL
);
INSERT INTO Readers (Reader_ID, Membership_Number, Reader_Name, fName, lName, Phone_Number,
 Email, Joining_Date)

VALUES
(1, 1001, 'Ali Alzahrani', 'Ali', 'Alzahrani', '0551111111', 'Ali.Alzahrani@gmail.com', '2024-01-15'),
(2, 1002, 'Maryam Alshareef', 'Maryam', 'Alshareef', '0502222222', 'Maryam.Alshareef@gmail.com', '2024-02-20'),
(3, 1003, 'Fatimah Alqahtani', 'Fatimah', 'Alqahtani', '0553333333', 'Fatimah.Alqahtani@gmail.com', '2024-03-10'),
(4, 1004, 'Abdullah Alotaibi', 'Abdullah', 'Alotaibi', '0504444444', 'Abdullah.Alotaibi@gmail.com', '2024-04-25'),
(5, 1005, 'Sarah Alotaibi', 'Sarah', 'Alotaibi', '0556666666', 'Sarah.Alotaibi@gmail.com', '2024-05-05');

UPDATE Readers
SET Phone_Number = '0567777777',
    Email = 'ali.newemail@gmail.com'
WHERE Reader_ID = 1;

DELETE FROM Readers
WHERE Reader_ID = 5;

use Library;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    fName VARCHAR(50),
    lName VARCHAR(50),
    Gender CHAR(1),
    Nationality VARCHAR(50),
    PhoneNumber VARCHAR(20),
    Address VARCHAR(100),
    City VARCHAR(50),
    Street VARCHAR(50),
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2),
    Department VARCHAR(50)
);

INSERT INTO Employees (EmployeeID, fName, lName, Gender, Nationality,
 PhoneNumber, Address, City, Street, DateOfBirth, Email, Salary, Department)
VALUES
    (1, 'Ahmed', 'Ali', 'M', 'Saudi Arabia', '05012345678', 'King Fahd Street', 'Riyadh', 'Central District', '1990-01-01', 'ahmed@example.com', 5000, 'Sales'),
    (2, 'Sara', 'Mohammed', 'F', 'Saudi Arabia', '0312345678', 'Dammam Corniche', 'Dammam', 'Al-Balad', '1995-05-15', 'sara@example.com', 6000, 'Human Resources'),
    (3, 'Ali', 'Hassan', 'M', 'Saudi Arabia', '0212345678', 'Al-Hajoun Street', 'Jeddah', 'Northern', '1988-11-20', 'ali@example.com', 4500, 'Information Technology'),
    (4, 'Fatima', 'Abdullah', 'F', 'Saudi Arabia', '012345678', 'An-Nasim District', 'Makkah', 'Ajyad', '1992-03-10', 'fatima@example.com', 5500, 'Finance'),
    (5, 'Mohamed', 'Saeed', 'M', 'Saudi Arabia', '0412345678', 'Old City', 'Medina', 'Al-Quba', '1985-07-25', 'mohamed@example.com', 6500, 'Management');

use Library;
SELECT * FROM Employees
ORDER BY Salary DESC;

use Library;
SELECT * FROM Employees
WHERE Salary > 5000;

use Library;
CREATE TABLE Borrowing (
    BorrowingID INT PRIMARY KEY,
     membership_number INT UNIQUE NOT NULL,
    BookID INT not null,
    BorrowingDate DATE,
    ExpectedReturnDate DATE,
    ActualReturnDate DATE,
    LateFees DECIMAL(10, 2),
FOREIGN KEY (membership_number) REFERENCES Readers(membership_number),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);
INSERT INTO Borrowing (BorrowingID, membership_number, BookID, BorrowingDate,
 ExpectedReturnDate, ActualReturnDate, LateFees) VALUES
(6, 1001 , 4, '2023-07-01', '2023-08-01', NULL, NULL),
(7, 1002 , 5, '2023-07-05', '2023-08-05', '2023-07-25', 0.00),
(8, 1003, 6, '2023-07-10', '2023-08-10', NULL, NULL),
(9,  1004, 7, '2023-07-15', '2023-08-15', NULL, NULL),
(10, 1005, 8, '2023-07-20', '2023-08-20', '2023-08-25', 2.50);

SELECT  membership_number, COUNT(*) as BorrowCount
FROM Borrowing
GROUP BY  membership_number
HAVING BorrowCount > 1;

SELECT r.reader_name, b.Publisher, br.BorrowingDate, br.ExpectedReturnDate
FROM Borrowing br
JOIN Readers r ON br. membership_number = r. membership_number
JOIN Books b ON br.BookID = b.BookID
WHERE br.ActualReturnDate IS NULL;

CREATE TABLE Requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    membership INT,
    request_status VARCHAR(20),
    request_date DATE,
    employee_id INT
);

INSERT INTO Requests (membership, request_status, request_date, employee_id) VALUES
(1, 'Pending', '2024-10-01', 101),
(2, 'Approved', '2024-10-02', 102),
(1, 'Rejected', '2024-10-03', 103),
(3, 'Pending', '2024-10-04', 104),
(2, 'Approved', '2024-10-05', 105);

SELECT *
FROM Requests
WHERE request_status = (SELECT request_status FROM Requests WHERE request_id = 2);

create schema if not exists Library;
use Library;
create table Books(
BookID int not null,
BookType varchar(50) not null,
Titel varchar(50) not null,
Language varchar(50) ,
PagesCount int not null,
Publisher varchar(50) not null,
constraint Books_PK primary key(BookID)
);
Insert into Books (BookID,BookType,Titel,Language,PagesCount,Publisher)
value
(5,'physics', 'Newtons laws',"English",150,'Thomas William'),
(6,'Novels','Little women',"English",350,'Louisa May'),
(7,'Crime literature','Sherlock Holmes',"English",200,'Arthur Conan'),
(8,'philosophy','Sufi world',"English",280,'Jostein Gaarder'),
(9,'geography','Marco Polo Maps',"English",500,'Marco Polo ');

SELECT titel
FROM
Books
group
by titel ;

SELECT BookType
FROM
Books
group by
BookType ; 


