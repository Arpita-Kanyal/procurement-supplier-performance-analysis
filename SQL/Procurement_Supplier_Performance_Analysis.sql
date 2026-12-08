-- =====================================================
-- PROJECT: Procurement & Supplier Performance Analysis
-- PHASE 2: SQL ANALYSIS
-- =====================================================

-- SECTION 1: DATA VALIDATION
-- Objective: Verify the number of records imported
-- into the procurement database.

-- Query 1: Count total purchase order records
SELECT COUNT(*) AS Total_Records
FROM Procurement_Raw_Data;

-- Query 2: Verify that each purchase order ID is unique
SELECT COUNT(DISTINCT PO_ID) AS Unique_PO_Count
FROM Procurement_Raw_Data;

-- Query 3: Identify the number of distinct suppliers
SELECT COUNT(DISTINCT Supplier) AS Total_Suppliers
FROM Procurement_Raw_Data;

-- Query 4: Identify duplicate purchase order IDs
-- Objective: Ensure that each PO_ID appears only once.

SELECT
    PO_ID,
    COUNT(*) AS Occurrence_Count
FROM Procurement_Raw_Data
GROUP BY PO_ID
HAVING COUNT(*) > 1;

-- Query 5: Check for missing values in key procurement columns
-- Objective: Identify incomplete records before analysis.

SELECT
    COUNT(*) FILTER (WHERE PO_ID IS NULL) AS Missing_PO_ID,
    COUNT(*) FILTER (WHERE Supplier IS NULL) AS Missing_Supplier,
    COUNT(*) FILTER (WHERE Total_Cost IS NULL) AS Missing_Total_Cost,
    COUNT(*) FILTER (WHERE Order_Date IS NULL) AS Missing_Order_Date,
    COUNT(*) FILTER (WHERE Delivery_Status IS NULL) AS Missing_Delivery_Status
FROM Procurement_Raw_Data;

-- Query 6: Identify blank text values
-- Objective: Check whether important text fields contain empty strings.

SELECT
    SUM(CASE WHEN TRIM(PO_ID) = '' THEN 1 ELSE 0 END) AS Blank_PO_ID,
    SUM(CASE WHEN TRIM(Supplier) = '' THEN 1 ELSE 0 END) AS Blank_Supplier,
    SUM(CASE WHEN TRIM(Category) = '' THEN 1 ELSE 0 END) AS Blank_Category,
    SUM(CASE WHEN TRIM(Item) = '' THEN 1 ELSE 0 END) AS Blank_Item,
    SUM(CASE WHEN TRIM(Region) = '' THEN 1 ELSE 0 END) AS Blank_Region
FROM Procurement_Raw_Data;

-- =====================================================
-- SECTION 2: PROCUREMENT OVERVIEW ANALYSIS
-- =====================================================

-- Query 7: Calculate key procurement performance metrics
-- Business Objective: Understand the overall procurement
-- spend, order volume and average order characteristics.

SELECT
    ROUND(SUM(Total_Cost), 2) AS Total_Procurement_Spend,
    COUNT(DISTINCT PO_ID) AS Total_PO_Count,
    ROUND(AVG(Total_Cost), 2) AS Average_Order_Value,
    ROUND(AVG(Quantity), 2) AS Average_Order_Quantity
FROM Procurement_Raw_Data;

-- Query 8: Analyse procurement spend by category
-- Business Objective: Identify categories with the
-- highest contribution to total procurement expenditure.

SELECT
    Category,
    ROUND(SUM(Total_Cost), 2) AS Category_Spend,
    COUNT(*) AS PO_Count,
    ROUND(
        SUM(Total_Cost) * 100.0 /
        (SELECT SUM(Total_Cost)
         FROM Procurement_Raw_Data), 2
    ) AS Spend_Contribution_Percent
FROM Procurement_Raw_Data
GROUP BY Category
ORDER BY Category_Spend DESC;

-- Query 9: Analyse procurement spend by supplier
-- Business Objective: Identify major suppliers based on
-- expenditure and purchase-order volume.

SELECT
    Supplier,
    ROUND(SUM(Total_Cost), 2) AS Total_Spend,
    COUNT(*) AS PO_Count,
    ROUND(AVG(Total_Cost), 2) AS Average_PO_Value
FROM Procurement_Raw_Data
GROUP BY Supplier
ORDER BY Total_Spend DESC;

-- Query 10: Calculate supplier contribution to total spend
-- Business Objective: Identify suppliers that account for
-- the largest share of overall procurement expenditure.

SELECT
    Supplier,
    ROUND(SUM(Total_Cost), 2) AS Total_Spend,
    ROUND(
        SUM(Total_Cost) * 100.0 /
        (SELECT SUM(Total_Cost)
         FROM Procurement_Raw_Data), 2
    ) AS Spend_Contribution_Percent
FROM Procurement_Raw_Data
GROUP BY Supplier
ORDER BY Spend_Contribution_Percent DESC;

-- Query 11: Analyse supplier delivery performance
-- Business Objective: Compare supplier reliability using
-- on-time delivery rate and average delivery delay.

SELECT
    Supplier,
    COUNT(*) AS Total_PO_Count,
    SUM(CASE
        WHEN Delivery_Status = 'On Time' THEN 1
        ELSE 0
    END) AS On_Time_PO_Count,
    ROUND(
        SUM(CASE
            WHEN Delivery_Status = 'On Time' THEN 1.0
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS On_Time_Rate_Percent,
    ROUND(AVG(Delay_Days), 2) AS Average_Delay_Days
FROM Procurement_Raw_Data
GROUP BY Supplier
ORDER BY On_Time_Rate_Percent DESC;

-- Query 12: Analyse delivery performance by region
-- Business Objective: Identify regions with better or
-- weaker supplier delivery performance.

SELECT
    Region,
    COUNT(*) AS Total_PO_Count,
    SUM(CASE
        WHEN Delivery_Status = 'On Time' THEN 1
        ELSE 0
    END) AS On_Time_PO_Count,
    ROUND(
        AVG(On_Time_Flag) * 100, 2
    ) AS On_Time_Rate_Percent,
    ROUND(AVG(Delay_Days), 2) AS Average_Delay_Days
FROM Procurement_Raw_Data
GROUP BY Region
ORDER BY On_Time_Rate_Percent DESC;

-- Query 13: Analyse delivery performance by buyer
-- Business Objective: Compare procurement delivery outcomes
-- across buyers to identify areas for further investigation.

SELECT
    Buyer,
    COUNT(*) AS Total_PO_Count,
    SUM(CASE
        WHEN Delivery_Status = 'On Time' THEN 1
        ELSE 0
    END) AS On_Time_PO_Count,
    ROUND(AVG(On_Time_Flag) * 100, 2) AS On_Time_Rate_Percent,
    ROUND(AVG(Delay_Days), 2) AS Average_Delay_Days
FROM Procurement_Raw_Data
GROUP BY Buyer
ORDER BY On_Time_Rate_Percent DESC;

-- Query 14: Analyse procurement spend by region
-- Business Objective: Compare procurement expenditure
-- and purchase-order volume across different regions.

SELECT
    Region,
    COUNT(*) AS PO_Count,
    ROUND(SUM(Total_Cost), 2) AS Total_Spend
FROM Procurement_Raw_Data
GROUP BY Region
ORDER BY Total_Spend DESC;

-- Query 15: Identify high-value purchase orders
-- Business Objective: Find purchase orders with a high
-- procurement value for closer monitoring.

SELECT
    PO_ID,
    Supplier,
    Category,
    Total_Cost,
    Region
FROM Procurement_Raw_Data
WHERE Total_Cost > 200000
ORDER BY Total_Cost DESC;

-- Query 16: Compare average purchase value by category
-- Business Objective: Identify categories with higher
-- average procurement transaction values.

SELECT
    Category,
    COUNT(*) AS PO_Count,
    ROUND(AVG(Total_Cost), 2) AS Average_PO_Value,
    ROUND(SUM(Total_Cost), 2) AS Total_Spend
FROM Procurement_Raw_Data
GROUP BY Category
ORDER BY Average_PO_Value DESC;

-- Query 17: Classify supplier delivery performance
-- Business Objective: Categorise suppliers based on
-- their on-time delivery performance.

SELECT
    Supplier,
    ROUND(AVG(On_Time_Flag) * 100, 2) AS On_Time_Rate,
    CASE
        WHEN AVG(On_Time_Flag) * 100 >= 95 THEN 'Excellent'
        WHEN AVG(On_Time_Flag) * 100 >= 90 THEN 'Good'
        WHEN AVG(On_Time_Flag) * 100 >= 80 THEN 'Needs Improvement'
        ELSE 'Critical'
    END AS Performance_Category
FROM Procurement_Raw_Data
GROUP BY Supplier
ORDER BY On_Time_Rate DESC;

-- Query 18: Rank suppliers by total procurement spend
-- Business Objective: Identify the highest-spend suppliers
-- and understand their relative importance in procurement.

SELECT
    Supplier,
    ROUND(SUM(Total_Cost), 2) AS Total_Spend,
    RANK() OVER (
        ORDER BY SUM(Total_Cost) DESC
    ) AS Spend_Rank
FROM Procurement_Raw_Data
GROUP BY Supplier
ORDER BY Spend_Rank;

-- Query 19: Identify suppliers requiring attention
-- Business Objective: Find suppliers with significant
-- procurement spend but weaker delivery performance.

SELECT
    Supplier,
    ROUND(SUM(Total_Cost), 2) AS Total_Spend,
    ROUND(AVG(On_Time_Flag) * 100, 2) AS On_Time_Rate
FROM Procurement_Raw_Data
GROUP BY Supplier
HAVING
    SUM(Total_Cost) > 1000000
    AND AVG(On_Time_Flag) * 100 < 90
ORDER BY Total_Spend DESC;

-- Query 20: Overall procurement performance summary
-- Business Objective: Generate an overall summary of
-- procurement expenditure, order volume and delivery performance.

SELECT
    COUNT(*) AS Total_PO_Count,
    ROUND(SUM(Total_Cost), 2) AS Total_Procurement_Spend,
    ROUND(AVG(Total_Cost), 2) AS Average_PO_Value,
    ROUND(AVG(On_Time_Flag) * 100, 2) AS Overall_On_Time_Rate,
    ROUND(AVG(Delay_Days), 2) AS Average_Delay_Days
FROM Procurement_Raw_Data;