

----- Task 1 ------

DECLARE @CityName NVARCHAR(50);
DECLARE @CustomersCount INT;

SET @CityName = 'Tripoli';

SELECT @CustomersCount = COUNT(*)
FROM Customers
WHERE City = @CityName;

PRINT 'The City Name is : ' + @CityName;
PRINT 'Total number of customers registered in that city: ' + CAST(@CustomersCount AS VARCHAR);

IF @CustomersCount > 0
	BEGIN
		PRINT @CityName + ' has Customers';
	END

ELSE

	BEGIN
		PRINT @CityName + ' dosnt have Customers';
	END
;

----- Task 2 ------

DECLARE @MinSalary DECIMAL(9,2);
SET @MinSalary = 2440;

IF EXISTS(SELECT 1 FROM Employees WHERE Salary < @MinSalary)
	BEGIN
		PRINT 'The compayn has employees earning less than min salary';
	END
ELSE
	BEGIN
		PRINT 'The compayn doesnt have any employees earning less than min salary';
	END
;

----- Task 3 ------

SELECT 
	*,
	CASE 
		WHEN StockQuantity IS NULL THEN 'Unknown'
		WHEN StockQuantity < 0 THEN 'Invalid Stock'
		WHEN StockQuantity = 0 THEN 'Out of Stock'
		WHEN StockQuantity <= 10 THEN 'Low Stock'
		WHEN StockQuantity <= 30 THEN 'Medium Stock'
    ELSE 'Available'

	END AS StockStatus

FROM Products;

----- Task 4 ------

SELECT 
	*,
	CASE 
		WHEN Status = 'Completed' THEN 'Successfully delivered'
		WHEN Status = 'Pending' THEN 'Awaiting processing'
		WHEN Status = 'Cancelled' THEN 'Order cancelled'

		ELSE 'Unknown status'
	END

	AS OrderDescription
FROM Orders;


----- Task 5 ------



DECLARE @StartDate DATE = '2025-04-01';
DECLARE @EndDate   DATE = '2025-05-01';

SELECT
    DATENAME(MONTH, @StartDate) AS MonthName,
    YEAR(@StartDate) AS SalesYear,

    COUNT(*) AS TotalOrders,

    COUNT(CASE WHEN Status = 'Completed' THEN 1 END)
        AS CompletedOrders,

    COUNT(CASE WHEN Status = 'Pending' THEN 1 END)
        AS PendingOrders,

    COUNT(CASE WHEN Status = 'Cancelled' THEN 1 END)
        AS CancelledOrders,

    COALESCE(
        SUM(CASE
                WHEN Status = 'Completed' THEN TotalAmount
            END), 0
    ) AS TotalSales,

    AVG(CASE
            WHEN Status = 'Completed' THEN TotalAmount
        END) AS AverageOrderAmount,

    MAX(CASE
            WHEN Status = 'Completed' THEN TotalAmount
        END) AS HighestOrderAmount,

    MIN(CASE
            WHEN Status = 'Completed' THEN TotalAmount
        END) AS LowestOrderAmount

FROM Orders
WHERE OrderDate >= @StartDate
  AND OrderDate < @EndDate;


----- Task 6 ------

SELECT 
    C.FullName AS CustomerName,
    C.City,
    COUNT(O.OrderID) AS NumOfOrders,
    COALESCE(SUM(O.TotalAmount), 0) AS TotalAmountSpent,

    CASE 
        WHEN COALESCE(SUM(O.TotalAmount), 0) >= 5000
            THEN 'Platinum'
        WHEN SUM(O.TotalAmount) >= 3000
            THEN 'Gold'
        WHEN SUM(O.TotalAmount) >= 1000
            THEN 'Silver'
        WHEN SUM(O.TotalAmount) > 0
            THEN 'Regular'
        ELSE 'No Purchases'
    END AS Classification

FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID

GROUP BY C.CustomerID, C.FullName, C.City;


----- Task 7 ------


SELECT 
    E.FullName AS EmployeeName,
    E.Department,

    COUNT(CASE
        WHEN O.Status = 'Completed' THEN O.OrderID
    END) AS CompletedOrdersCount,

    COALESCE(SUM(CASE
        WHEN O.Status = 'Completed' THEN O.TotalAmount
    END), 0) AS TotalSalesAmount,

    AVG(CASE
        WHEN O.Status = 'Completed' THEN O.TotalAmount
    END) AS AvgOrderAmount,

    CASE
        WHEN COALESCE(SUM(CASE
            WHEN O.Status = 'Completed' THEN O.TotalAmount
        END), 0) > 10000 THEN 'Excellent'

        WHEN SUM(CASE
            WHEN O.Status = 'Completed' THEN O.TotalAmount
            ELSE 0
        END) > 5000 THEN 'Great'

        WHEN SUM(CASE
            WHEN O.Status = 'Completed' THEN O.TotalAmount
            ELSE 0
        END) > 3000 THEN 'Good'

        WHEN SUM(CASE
            WHEN O.Status = 'Completed' THEN O.TotalAmount
            ELSE 0
        END) > 1000 THEN 'Average'

        ELSE 'Needs Improvement'
    END AS PerformanceLevel

FROM Employees AS E
LEFT JOIN Orders AS O
    ON E.EmployeeID = O.EmployeeID

WHERE E.Department = 'Sales'

GROUP BY E.EmployeeID, E.FullName, E.Department;



----- Task 8 ------


SELECT 
	O.OrderID,
	C.FullName AS CustomerName,
	E.FullName AS EmployeeName,
	O.OrderDate,
	O.TotalAmount,
	O.Status,
	CASE
		WHEN O.TotalAmount >= 2000 THEN 'Premium'
		WHEN O.TotalAmount >= 1000 THEN 'Large'
		WHEN O.TotalAmount >= 500 THEN 'Medium'
		ELSE 'Small'
	END AS OrderValue

FROM Orders AS O

INNER JOIN Customers AS C
	ON O.CustomerID = C.CustomerID

INNER JOIN Employees AS E
	ON O.EmployeeID = E.EmployeeID

ORDER BY O.OrderDate DESC;


----- Task 9 ------



-- For example: Report for the first sixths Months in the year
DECLARE @StartDate DATE = '2025-01-01';
DECLARE @EndDate DATE = EOMONTH('2025-06-01');


SELECT 
	COUNT(*) AS TotalOrders,

	COUNT(CASE
			WHEN Status = 'Completed' THEN 1
			ELSE NULL
			END
	) AS CompletedOrders,

	COUNT(CASE
			WHEN Status = 'Pending' THEN 1
			ELSE NULL
			END
	) AS PendingOrders,
	
	COUNT(CASE
			WHEN Status = 'Cancelled' THEN 1
			ELSE NULL
			END
	) AS CancelledOrders,
	
	COALESCE(
		SUM(CASE 
			WHEN Status = 'Completed' THEN TotalAmount 
			END), 
		0) AS TotalCompletedSales,

	AVG(CASE 
			WHEN Status = 'Completed' THEN TotalAmount 
		END
	 ) AS AvgCompletedOrderAmount

FROM Orders
WHERE 
	OrderDate >= @StartDate AND 
	OrderDate <= DATEADD(DAY, 1, @EndDate);

-- why DATEADD HERE ????

-- way ###### 1 ######
--Since @EndDate is a DATE and OrderDate is a DATETIME, this condition has a subtle problem.
--EOMONTH('2025-06-01') returns 2025-06-30, which SQL Server interprets as midnight:
--2025-06-30 00:00:00
--That means orders later on June 30 won't be included.

-- way ###### 2 ######
--Can I cast OrderDate to DATE instead of adding one day?
--Why? Applying CAST() to the column can prevent SQL Server from efficiently using an index on OrderDate in some cases. Comparing the original column directly is generally more index-friendly.




----- Task 10 ------



DECLARE @CustomerID INT = 1;

IF EXISTS (SELECT * FROM Customers WHERE CustomerID = @CustomerID)
	BEGIN
		SELECT 
			*
		FROM Customers AS C
		LEFT JOIN Orders AS O
			ON C.CustomerID = O.CustomerID
		WHERE C.CustomerID = @CustomerID

	END

ELSE
	BEGIN
		PRINT 'Customer Was not found!';
	END




----- Task 11 ------


DECLARE @TargetSales DECIMAL(10,2) = 5000;

DECLARE @ActualSales DECIMAL(10,2);

SELECT
	@ActualSales = COALESCE(SUM(CASE 
									WHEN Status = 'Completed' THEN TotalAmount
									ELSE 0
								END), 0)
FROM Orders 


IF @ActualSales > @TargetSales
	BEGIN
		SELECT 
			TargetSales = @TargetSales,
			ActualSales = @ActualSales,
			Result = 'Exceeded';
	END

ELSE IF  @ActualSales = @TargetSales
	BEGIN
		SELECT 
			TargetSales = @TargetSales,
			ActualSales = @ActualSales,
			Result = 'Reached';
	END

ELSE
	BEGIN
		SELECT 
			TargetSales = @TargetSales,
			ActualSales = @ActualSales,
			Result = 'Below The Target ';
	END




----- Task 12 ------



DECLARE @HiringDate DATE = '2025-12-02';
DECLARE @Today DATE = CAST(GETDATE() AS DATE);

SELECT
    DATEDIFF(DAY, @HiringDate, @Today) AS NumOfDays,

    DATEDIFF(MONTH, @HiringDate, @Today)
    - CASE
        WHEN DAY(@Today) < DAY(@HiringDate) THEN 1
        ELSE 0
      END AS NumOfCompleteMonths,

    DATEDIFF(YEAR, @HiringDate, @Today)
    - CASE
        WHEN MONTH(@Today) < MONTH(@HiringDate)
          OR (
              MONTH(@Today) = MONTH(@HiringDate)
              AND DAY(@Today) < DAY(@HiringDate)
          )
        THEN 1
        ELSE 0
      END AS NumOfCompleteYears,

    CASE
        WHEN YEAR(@HiringDate) = YEAR(@Today) THEN 'Yes'
        ELSE 'No'
    END AS DoesBelongToCurrentYear;



----- Task 13 ------


	
SELECT 
	COUNT(*) AS TotalOrders,
	COUNT(CASE WHEN Status = 'Completed' THEN 1 END)  AS CompletedOrders,
	COUNT(CASE WHEN Status = 'Pending' THEN 1 END)  AS PendingOrders,
	COUNT(CASE WHEN Status = 'Cancelled' THEN 1 END)  AS CancelledOrders,
	COALESCE( 
		SUM(CASE 
				WHEN Status = 'Completed' THEN TotalAmount
				ELSE 0
			END
		), 0
	) AS TotalRevenue,

	AVG(CASE 
			WHEN Status = 'Completed' THEN TotalAmount
		END
	) AS AverageOrderValue,

	MAX(CASE 
			WHEN Status = 'Completed' THEN TotalAmount
		END
	) AS BestOrder,

    (COUNT(CASE WHEN Status = 'Cancelled' THEN 1 END) * 100.0) / NULLIF(COUNT(*), 0) 
	AS CancellationRatePercentage
	
FROM Orders;



----- Task 14 ------


-- 1. Product Details
SELECT
    ProductName,
    Category,
    UnitPrice,
    StockQuantity,
    UnitPrice * StockQuantity AS InventoryValue,

    CASE
        WHEN StockQuantity = 0 THEN 'Out of Stock'
        WHEN StockQuantity <= 10 THEN 'Low Stock'
        ELSE 'Available'
    END AS StockStatus

FROM Products;


-- 2. Inventory Summary
SELECT
    COUNT(*) AS TotalProducts,

    COUNT(CASE
        WHEN StockQuantity = 0 THEN 1
    END) AS OutOfStockProducts,

    COUNT(CASE
        WHEN StockQuantity > 0 AND StockQuantity <= 10 THEN 1
    END) AS LowStockProducts,

    COALESCE(SUM(UnitPrice * StockQuantity), 0)
        AS TotalInventoryValue

FROM Products;



----- Task 15 ------


SELECT
    *,
    CompletedSales - PreviousMonthsCompletedSales AS Difference
FROM
(
    SELECT
        MONTH(OrderDate) AS MonthNumber,
        DATENAME(MONTH, OrderDate) AS MonthName,

        COUNT(*) AS TotalOrders,

        COUNT(CASE
            WHEN Status = 'Completed' THEN 1
        END) AS CompletedOrders,

        COUNT(CASE
            WHEN Status = 'Cancelled' THEN 1
        END) AS CancelledOrders,

        COALESCE(
            SUM(CASE
                WHEN Status = 'Completed' THEN TotalAmount
                ELSE 0
            END), 0
        ) AS CompletedSales,

        (
            SELECT COALESCE(
                SUM(CASE
                    WHEN O2.Status = 'Completed'
                    THEN O2.TotalAmount
                    ELSE 0
                END), 0
            )
            FROM Orders AS O2
            WHERE O2.OrderDate >= DATEADD(
                MONTH, -1,
                DATEFROMPARTS(
                    YEAR(O1.OrderDate),
                    MONTH(O1.OrderDate),
                    1
                )
            )
            AND O2.OrderDate < DATEFROMPARTS(
                YEAR(O1.OrderDate),
                MONTH(O1.OrderDate),
                1
            )
        ) AS PreviousMonthsCompletedSales

    FROM Orders AS O1

    GROUP BY
        YEAR(OrderDate),
        MONTH(OrderDate),
        DATENAME(MONTH, OrderDate)
) AS Result
ORDER BY MonthNumber;
