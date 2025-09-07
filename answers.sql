-- SQL query to get the firstName, lastName, email, and officeCode of all employees with inner join on offices table
USE salesdb;

SELECT 
	E.firstName,
	E.lastName,
	E.email,
	E.officeCode
FROM 
	employees AS E
INNER JOIN 
	offices AS O
ON 
	E.officeCode = O.officeCode;

-- SQL query to get the productName, productVendor, and productLine from the products table with left join on productLines table
SELECT 
	p.productName, 
	p.productVendor, 
	p.productLine
FROM 
	products AS p
LEFT JOIN 
	productLines AS pl
ON 
	p.productLine = pl.productLine;

-- SQL query to get the orderDate, shippedDate, status, and customerNumber from the orders table with right join on customers table
SELECT 
	O.orderDate, 
	O.shippedDate, 
	O.status,
    O.customerNumber
FROM 
	customers AS C
RIGHT JOIN 
	orders AS O
ON 
	C.customerNumber = O.customerNumber
LIMIT 10;