CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE DEFAULT (CURRENT_DATE),
    TotalAmount DECIMAL(10,2) NOT NULL,
    CustomerID INT NOT NULL,
    
    CONSTRAINT fk_orders_customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);