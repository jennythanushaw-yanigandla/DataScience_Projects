-- powerbi_classicmodels Database MySQL Analysis
-- ----------------------------------------------

USE powerbi_classicmodels;

-- Customer Analysis :
-- -------------------

SELECT 
    COUNT(*) AS Customer_Count
FROM
    customers;

-- 2. Calculate average credit limit for customers

SELECT 
    ROUND(AVG(creditLimit), 2) AS avg_creditLimit_for_customers
FROM
    customers;

-- 3. Find the customers with zero creditLimit

SELECT 
    c.customerNumber, c.customerName, c.creditLimit
FROM
    customers AS c
        LEFT JOIN
    orders AS o ON c.customerNumber = o.customerNumber
WHERE
    c.creditLimit < 1;

SELECT 
    customerNumber, customerName, creditLimit
FROM
    customers
WHERE
    customernumber NOT IN (SELECT 
            customerNumber
        FROM
            orders);

-- 4. Customer Credit Limits and Balances

SELECT 
    customerName, creditLimit, SUM(amount) AS outstandingBalance
FROM
    Customers
        LEFT JOIN
    Payments ON Customers.customerNumber = Payments.customerNumber
GROUP BY customerName , creditLimit;


-- 5. Customers count/distribution by country wise

SELECT 
    c.country AS country,
    COUNT(c.customerNumber) AS customer_count
FROM
    customers c
GROUP BY country;

-- 6. Find top 5 customers by sales

SELECT 
    c.customerNumber,
    c.customerName,
    SUM(od.quantityOrdered * od.priceEach) AS Total_Sales
FROM
    customers AS c
        INNER JOIN
    orders AS o ON c.customerNumber = o.customerNumber
        INNER JOIN
    orderdetails AS od ON o.orderNumber = od.orderNumber
GROUP BY 1 , 2
ORDER BY Total_Sales DESC
LIMIT 5;

-- 7. Find high order value Customers

SELECT 
    Customers.customerNumber,
    customerName,
    COUNT(Orders.orderNumber) AS totalOrders,
    AVG(quantityOrdered * priceEach) AS averageOrderValue
FROM
    Customers
        JOIN
    Orders ON Customers.customerNumber = Orders.customerNumber
        JOIN
    OrderDetails ON Orders.orderNumber = OrderDetails.orderNumber
GROUP BY Customers.customerNumber
ORDER BY totalOrders DESC;
    
-- 8. Find sales performance of Sales Representatives

SELECT 
    CONCAT(firstName, ' ', lastName) AS salesRep,
    SUM(quantityOrdered * priceEach) AS totalSales
FROM
    Employees
        JOIN
    Customers ON Employees.employeeNumber = Customers.salesRepEmployeeNumber
        JOIN
    Orders ON Customers.customerNumber = Orders.customerNumber
        JOIN
    OrderDetails ON Orders.orderNumber = OrderDetails.orderNumber
GROUP BY salesRep;
    
-- Employees Analysis :
-- --------------------

SELECT 
    CONCAT(firstName, ' ', lastName) AS employee_Name,
    SUM(quantityOrdered * priceEach) AS total_Sales,
    ROUND(AVG(DATEDIFF(shippedDate, orderDate)), 0) AS avg_OrderProcessingDays
FROM
    Employees
        JOIN
    Customers ON Employees.employeeNumber = Customers.salesRepEmployeeNumber
        JOIN
    Orders ON Customers.customerNumber = Orders.customerNumber
        JOIN
    OrderDetails ON Orders.orderNumber = OrderDetails.orderNumber
GROUP BY employee_Name;
    
-- 2. Find top 5 employees by total_sales

SELECT 
    CONCAT(e.firstName, ' ', e.lastName) AS employee_Name,
    SUM(od.quantityOrdered * od.priceEach) AS total_sales
FROM
    employees AS e
        INNER JOIN
    customers AS c ON e.employeeNumber = c.salesRepEmployeeNumber
        INNER JOIN
    orders o ON c.customerNumber = o.customerNumber
        INNER JOIN
    orderdetails AS od ON o.orderNumber = od.orderNumber
GROUP BY employee_name
ORDER BY total_sales DESC
LIMIT 5;

-- 3. Find employees reports to

SELECT 
    e.employeeNumber AS EmployeeNumber,
    CONCAT(e.firstName, ' ', e.lastName) AS employee_Name,
    e.jobTitle AS JobTitle,
    m.employeeNumber AS ManagerEmployeeNumber,
    m.firstName AS ManagerFirstName,
    m.lastName AS ManagerLastName
FROM
    employees e
        LEFT JOIN
    employees m ON e.reportsTo = m.employeeNumber;
    
-- 3. Offices Analysis:
-- --------------------

SELECT 
    officeCode, city, territory, country
FROM
    offices;

-- 2. Find employees working under which offices

SELECT 
    e.employeeNumber,
    CONCAT(e.firstName, ' ', e.lastName) AS employeeName,
    o.officeCode,
    o.country
FROM
    employees AS e
        LEFT JOIN
    offices AS o ON e.officeCode = o.officeCode;

-- 3. Find offices generating highest revenue

SELECT 
    o.officeCode,
    o.country,
    SUM(od.quantityOrdered * od.priceEach) AS total_sales,
    SUM(((od.quantityOrdered * od.priceEach) * 100) / total_sum.total_sales) AS Total_Sales_Percentage
FROM
    offices AS o
        LEFT JOIN
    employees AS e ON o.officeCode = e.officeCode
        INNER JOIN
    customers AS c ON e.employeeNumber = c.salesRepEmployeeNumber
        INNER JOIN
    orders AS ord ON c.customerNumber = ord.customerNumber
        INNER JOIN
    orderdetails AS od ON ord.orderNumber = od.orderNumber
        JOIN
    (SELECT 
        SUM(od.quantityOrdered * od.priceEach) AS total_sales
    FROM
        orderdetails AS od) AS total_sum
GROUP BY o.officeCode , o.country
ORDER BY total_sales DESC , Total_Sales_Percentage DESC;

-- 4. Orders/oderDetails Analysis:
-- --------------------------------

-- 1. Find Shipping days

SELECT 
    c.customerNumber,
    c.customerName,
    ROUND(AVG(DATEDIFF(shippedDate, orderDate)), 0) AS avg_shipment_days
FROM
    customers AS c
        INNER JOIN
    orders AS o ON c.customerNumber = o.customerNumber
GROUP BY 1 , 2;

-- 2. Find customers shipping status

SELECT 
    c.customerNumber,
    c.customerName,
    o.status AS shipping_status
FROM
    customers AS c
        INNER JOIN
    orders AS o ON c.customerNumber = o.customerNumber;

-- 3. Find quantityOrdered by country

SELECT 
    c.country, SUM(od.quantityOrdered) AS quantity_ordered
FROM
    customers AS c
        INNER JOIN
    orders AS o ON c.customerNumber = o.customerNumber
        INNER JOIN
    orderdetails AS od ON o.orderNumber = od.orderNumber
GROUP BY c.country;

-- 5. Products/productlines Analysis:
-- ----------------------------------
-- 1. Find productlines and productnames

SELECT 
    pl.productLine, p.productName
FROM
    productlines AS pl
        LEFT JOIN
    products AS p ON pl.productLine = p.productLine;

-- 2. Find top 10 profitable products

SELECT 
    p.productLine,
    p.productCode,
    p.productName,
    ((SUM(od.quantityOrdered * od.priceEach)) - (SUM(p.buyPrice * od.quantityOrdered))) AS profit
FROM
    products AS p
        LEFT JOIN
    orderdetails AS od ON p.productCode = od.productCode
GROUP BY 1 , 2 , 3
ORDER BY profit DESC
LIMIT 10;

-- 3. Find productlines genearting overall profit

SELECT 
    p.productLine,
    ((SUM(od.quantityOrdered * od.priceEach)) - (SUM(p.buyPrice * od.quantityOrdered))) AS profit
FROM
    products AS p
        LEFT JOIN
    orderdetails AS od ON p.productCode = od.productCode
GROUP BY 1
ORDER BY profit DESC;

-- 4. Find Inventory Levels
SELECT 
    productName, quantityInStock
FROM
    Products;

-- 5. QuantityOrdered/ Quantity Sold Over Time
SELECT 
    orderDate, productName, quantityOrdered
FROM
    OrderDetails
        JOIN
    Orders ON OrderDetails.orderNumber = Orders.orderNumber
        JOIN
    Products ON OrderDetails.productCode = Products.productCode
ORDER BY orderDate;
    
-- 6. Find Product Lines total_sales
SELECT 
    ProductLines.productLine,
    SUM(quantityOrdered * priceEach) AS totalSales
FROM
    OrderDetails
        JOIN
    Products ON OrderDetails.productCode = Products.productCode
        JOIN
    ProductLines ON Products.productLine = ProductLines.productLine
GROUP BY ProductLines.productLine;

-- 7.  Find top 5 Products with Low Stock
SELECT 
    productCode, productName, quantityInStock
FROM
    Products
ORDER BY quantityInStock
LIMIT 5;

-- 6. Payments Analysis :
-- ----------------------

SELECT 
    c.customerNumber,
    c.customerName,
    SUM(p.amount) AS total_Payments
FROM
    Customers c
        JOIN
    Payments p ON c.customerNumber = p.customerNumber
GROUP BY c.customerNumber
ORDER BY total_Payments DESC
LIMIT 5;

-- 5. Customers with Overdue in  Payments
SELECT 
    c.customerNumber,
    c.customerName,
    o.orderNumber,
    o.orderDate,
    p.paymentDate,
    (o.orderDate - p.paymentDate) AS daysOverdue
FROM
    Customers c
        JOIN
    Orders o ON c.customerNumber = o.customerNumber
        JOIN
    Payments p ON c.customerNumber = p.customerNumber
WHERE
    p.paymentDate IS NULL
        OR p.paymentDate > o.orderDate;
    
-- 7. Sales Analysis :
-- ------------------

SELECT 
    c.country,
    SUM(od.quantityOrdered * od.priceEach) AS totalSales
FROM
    OrderDetails od
        JOIN
    Orders o ON od.orderNumber = o.orderNumber
        JOIN
    Customers c ON o.customerNumber = c.customerNumber
GROUP BY c.country
ORDER BY totalSales DESC;

-- 2. Find most Selling Products
SELECT 
    productName, SUM(quantityOrdered * priceEach) AS revenue
FROM
    Products
        JOIN
    OrderDetails ON Products.productCode = OrderDetails.productCode
GROUP BY productName
ORDER BY revenue DESC
LIMIT 10;

-- 3. Sales based on years and month wise

SELECT 
    YEAR(o.orderDate) AS Year,
    MONTHNAME(o.orderDate) AS Month_Name,
    SUM(od.quantityOrdered * od.priceEach) AS Revenue
FROM
    orders AS o
        INNER JOIN
    orderdetails AS od ON o.orderNumber = od.orderNumber
GROUP BY Year , Month_Name
ORDER BY revenue DESC;

-- 4. Sales based on only years


SELECT DISTINCT
    country
FROM
    customers;

SELECT 
    c.country, SUM(od.quantityOrdered * od.priceEach) AS Revenue
FROM
    customers AS c
        LEFT JOIN
    orders AS o ON c.customerNumber = o.customerNumber
        INNER JOIN
    orderdetails AS od ON o.orderNumber = od.orderNumber
GROUP BY 1
ORDER BY Revenue DESC;

-- Creating Views:
-- ----------------

-- Creating view for total_sales/Revenue

CREATE VIEW TotalSalesView AS
    SELECT 
        SUM(od.quantityOrdered * od.priceEach) AS Revenue
    FROM
        orderdetails AS od;

SELECT 
    *
FROM
    totalsalesview;

-- Creating a view for Profit

CREATE VIEW ProfitView AS
    SELECT 
        ((SUM(od.quantityOrdered * od.priceEach)) - (SUM(p.buyPrice * od.quantityOrdered))) AS profit
    FROM
        orderdetails AS od
            INNER JOIN
        products AS p ON od.productCode = p.productCode;

SELECT 
    *
FROM
    profitview;
