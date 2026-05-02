USE master;
GO

IF DB_ID('BookNook') IS NOT NULL
BEGIN
    ALTER DATABASE BookNook SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BookNook;
END
GO

CREATE DATABASE BookNook;
GO

USE BookNook;
GO

-- 1. Tables (Normalization)
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Price DECIMAL(5, 2) NOT NULL,
    StockQuantity INT NOT NULL,
    AuthorID INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    BookID INT,
    QuantitySold INT,
    SaleDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);
GO

-- 2. Indexing
CREATE INDEX idx_book_title ON Books(Title);
GO

-- 3. Insert Data
INSERT INTO Authors (AuthorID, FullName) VALUES 
(1, 'Frank Herbert'),
(2, 'J.K. Rowling');

INSERT INTO Books (BookID, Title, Price, StockQuantity, AuthorID) VALUES 
(101, 'Dune', 25.00, 10, 1),
(102, 'Harry Potter', 20.00, 5, 2),
(103, 'Fantastic Beasts', 15.00, 0, 2); 
GO

-- 4. Views
CREATE VIEW ActiveInventory AS
SELECT 
    b.Title, 
    a.FullName AS AuthorName, 
    b.Price, 
    b.StockQuantity
FROM Books b
JOIN Authors a ON b.AuthorID = a.AuthorID
WHERE b.StockQuantity > 0;
GO

-- 5. Functions
CREATE FUNCTION dbo.GetDiscountPrice(@OriginalPrice DECIMAL(5,2))
RETURNS DECIMAL(5,2)
AS
BEGIN
    RETURN @OriginalPrice * 0.90;
END;
GO

-- 6. Stored Procedures
CREATE PROCEDURE dbo.RestockBook 
    @targetBookID INT, 
    @addedQty INT
AS
BEGIN
    UPDATE Books 
    SET StockQuantity = StockQuantity + @addedQty 
    WHERE BookID = @targetBookID;
END;
GO

-- 7. Transactions
BEGIN TRANSACTION;

INSERT INTO Sales (SaleID, BookID, QuantitySold, SaleDate) 
VALUES (5001, 101, 1, '2026-05-03');

UPDATE Books 
SET StockQuantity = StockQuantity - 1 
WHERE BookID = 101;

COMMIT TRANSACTION;
GO

-- 8. Execution & Testing
EXEC dbo.RestockBook @targetBookID = 103, @addedQty = 15;

DELETE FROM Books WHERE BookID = 102;

SELECT * FROM ActiveInventory;

SELECT Title, Price AS NormalPrice, dbo.GetDiscountPrice(Price) AS SalePrice FROM Books;
GO