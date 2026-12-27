--Task 1: Customer Registration Summary
--Declare a variable containing a city name.
--Display:
--- The city name.
--- Total number of customers registered in that city.
--- A message indicating whether the city has customers or not using IF / ELSE.


--#################################################


--Task 2: Employee Salary Evaluation
--Declare a variable for the minimum acceptable salary.
--Use IF / ELSE to determine whether the company has any employees earning below that salary.
--Display an appropriate message.


--#################################################


--Task 3: Product Stock Evaluation
--Write a query displaying all products with an additional column called StockStatus.
--Use CASE:
--Stock quantity Stock status
--0	Out of Stock
--1–10	Low Stock
--11–30	Medium Stock
--Above 30	Available


--#################################################


--Task 4: Order Status Description
--Display all orders with an additional column called OrderDescription.
--Use CASE to translate statuses:
--- Completed → Successfully delivered.
--- Pending → Awaiting processing.
--- Cancelled → Order cancelled.
--- Anything else → Unknown status.


--#################################################


--Task 5: Monthly Sales Report
--Create a report displaying:
--- Month name. 
--- Total number of orders.
--- Total sales amount.
--- Average order amount.
--- Highest order amount.
--- Lowest order amount.


--#################################################

--Task 6: Customer Classification Report

--Display every customer with:
--- Customer name.
--- City.
--- Total number of orders.
--- Total amount spent.
--- Customer classification.
--Use CASE to classify customers:
--Total spending	Classification
--0	No Purchases
--Below 1000	Regular
--1000–2999	Silver
--3000–4999	Gold
--5000+	Platinum
--Important: Include customers who haven't placed any orders.


--#################################################


--Task 7: Employee Performance Report

--Management wants to evaluate employees in the Sales department.
--Display:
--- Employee name.
--- Department. 
--- Number of orders processed.
--- Total sales amount.
--- Average order amount.
--- Performance level.
--Define performance levels using your own CASE conditions based on total sales.
--Only count completed orders when calculating sales performance.


--#################################################


--Task 8: Order Analysis Report

--Create a report displaying:
--- Order ID.
--- Customer name.
--- Employee name.
--- Order date.
--- Total amount.
--- Order status.
--- Order value classification.
--Classify orders as:
--- Small: Below 500.
--- Medium: 500–999.
--- Large: 1000–1999.
--- Premium: 2000 or above.
--Use appropriate joins and CASE.


--#################################################


--Task 9: Dynamic Sales Report

--Declare two variables:
--DECLARE @StartDate DATE;
--DECLARE @EndDate DATE;
--Assign appropriate values.
--Generate a sales report based on the supplied date range.
--The report should display:
--- Total orders.
--- Completed orders.
--- Pending orders.
--- Cancelled orders.
--- Total completed sales.
--- Average completed order amount.



--#################################################



--Task 10: Customer Search

--Declare:
--DECLARE @CustomerID INT = 1;
--Use IF / ELSE to check whether the customer exists.
--- If the customer exists, display their complete information and order history.
--- Otherwise, display a message indicating that the customer was not found.



--#################################################



--Task 11: Sales Target Evaluation

--Declare a variable:
--DECLARE @SalesTarget DECIMAL(10,2) = 5000;
--Calculate total completed sales.
--Then use IF / ELSE IF / ELSE to determine whether:
--- Sales exceeded the target.
--- Sales reached the target.
--- Sales are below the target.
--Display the target, actual sales, and the result.


--#################################################


--Task 12: Business Date Analysis

--Declare a date variable representing a specific date.
--Use date functions to calculate:
--- Number of days since that date.
--- Number of months since that date.
--- Number of years since that date.
--- Whether the date belongs to the current year.
--Use DATEDIFF, YEAR, and other appropriate functions.
--Be careful about the difference between DATEDIFF and calculating an exact elapsed duration.



--#################################################





--Stage 4 — Professional management reports

--Real-world practice
--These are mini-projects. Try to combine everything you've learned.

--Task 13: Executive Sales Dashboard

--Prepare a single report containing these KPIs:
--KPI	Description
--Total Orders	All registered orders
--Completed Orders	Successfully completed orders
--Pending Orders	Orders awaiting processing
--Cancelled Orders	Cancelled orders
--Total Revenue	Revenue from completed orders
--Average Order Value	Average completed order amount
--Best Order	Highest completed order
--Cancellation Rate	Percentage of cancelled orders
--Use variables where appropriate, aggregate functions, CASE, and calculations.



--#################################################




--Task 14: Inventory Management Report

--Management wants to identify inventory problems.

--Display:
--- Product name.
--- Category.
--- Unit price.
--- Stock quantity.
--- Estimated inventory value (UnitPrice * StockQuantity).
--- Stock status.
--Then calculate:
--- Total number of products.
--- Number of out-of-stock products.
--- Number of low-stock products.
--- Total inventory value.



--#################################################



--Task 15: Monthly Business Performance

--Create a report that compares monthly business performance.

--For every month, display:
--- Month name.
--- Total orders.
--- Completed orders.
--- Cancelled orders.
--- Completed sales.
--- Previous month's completed sales.
--- Difference between current and previous month.
--This is a particularly useful exercise because it introduces the kind of report you might eventually build using window functions.