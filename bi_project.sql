USE AdventureWorksDW2025;
GO

SELECT 
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

CREATE SCHEMA bi;
GO

CREATE OR ALTER VIEW bi.vw_FactInternetSales AS
SELECT
    SalesOrderNumber,
    SalesOrderLineNumber,

    OrderDateKey,
    DueDateKey,
    ShipDateKey,

    CustomerKey,
    ProductKey,
    PromotionKey,
    CurrencyKey,
    SalesTerritoryKey,

    OrderQuantity,
    UnitPrice,
    ExtendedAmount,
    DiscountAmount,
    ProductStandardCost,
    TotalProductCost,
    SalesAmount,
    TaxAmt,
    Freight,

    SalesAmount - TotalProductCost AS GrossProfit
FROM dbo.FactInternetSales;
GO

CREATE OR ALTER VIEW bi.vw_DimDate AS
SELECT
    DateKey,
    FullDateAlternateKey AS FullDate,
    EnglishDayNameOfWeek AS DayName,
    DayNumberOfWeek,
    DayNumberOfMonth,
    DayNumberOfYear,
    WeekNumberOfYear,
    EnglishMonthName AS MonthName,
    MonthNumberOfYear,
    CalendarQuarter,
    CalendarSemester,
    CalendarYear,
    FiscalQuarter,
    FiscalSemester,
    FiscalYear
FROM dbo.DimDate;
GO

CREATE OR ALTER VIEW bi.vw_DimProduct AS
SELECT
    p.ProductKey,
    p.ProductAlternateKey,
    p.EnglishProductName AS ProductName,
    p.Color,
    p.Size,
    p.SizeRange,
    p.Weight,
    p.StandardCost,
    p.ListPrice,
    p.ProductLine,
    p.DealerPrice,
    p.Class,
    p.Style,
    p.ModelName,
    p.EnglishDescription AS ProductDescription,

    ps.ProductSubcategoryKey,
    ps.EnglishProductSubcategoryName AS ProductSubcategory,

    pc.ProductCategoryKey,
    pc.EnglishProductCategoryName AS ProductCategory
FROM dbo.DimProduct p
LEFT JOIN dbo.DimProductSubcategory ps
    ON p.ProductSubcategoryKey = ps.ProductSubcategoryKey
LEFT JOIN dbo.DimProductCategory pc
    ON ps.ProductCategoryKey = pc.ProductCategoryKey;
GO

CREATE OR ALTER VIEW bi.vw_DimCustomer AS
SELECT
    c.CustomerKey,
    c.GeographyKey,
    c.CustomerAlternateKey,
    c.Title,
    c.FirstName,
    c.MiddleName,
    c.LastName,

    CONCAT(
        c.FirstName,
        ' ',
        ISNULL(c.MiddleName + ' ', ''),
        c.LastName
    ) AS FullName,

    c.BirthDate,
    DATEDIFF(YEAR, c.BirthDate, GETDATE()) AS Age,
    c.MaritalStatus,
    c.Gender,
    c.EmailAddress,
    c.YearlyIncome,
    c.TotalChildren,
    c.NumberChildrenAtHome,
    c.EnglishEducation AS Education,
    c.EnglishOccupation AS Occupation,
    c.HouseOwnerFlag,
    c.NumberCarsOwned,
    c.DateFirstPurchase,
    c.CommuteDistance,

    g.City,
    g.StateProvinceName,
    g.EnglishCountryRegionName AS Country,
    g.PostalCode,

    st.SalesTerritoryKey,
    st.SalesTerritoryRegion,
    st.SalesTerritoryCountry,
    st.SalesTerritoryGroup
FROM dbo.DimCustomer c
LEFT JOIN dbo.DimGeography g
    ON c.GeographyKey = g.GeographyKey
LEFT JOIN dbo.DimSalesTerritory st
    ON g.SalesTerritoryKey = st.SalesTerritoryKey;
GO

CREATE OR ALTER VIEW bi.vw_DimSalesTerritory AS
SELECT
    SalesTerritoryKey,
    SalesTerritoryAlternateKey,
    SalesTerritoryRegion,
    SalesTerritoryCountry,
    SalesTerritoryGroup
FROM dbo.DimSalesTerritory;
GO

CREATE OR ALTER VIEW bi.vw_DimPromotion AS
SELECT
    PromotionKey,
    PromotionAlternateKey,
    EnglishPromotionName AS PromotionName,
    EnglishPromotionType AS PromotionType,
    EnglishPromotionCategory AS PromotionCategory,
    DiscountPct,
    EnglishPromotionName,
    StartDate,
    EndDate,
    MinQty,
    MaxQty
FROM dbo.DimPromotion;
GO

CREATE OR ALTER VIEW bi.vw_DimCurrency AS
SELECT
    CurrencyKey,
    CurrencyAlternateKey,
    CurrencyName
FROM dbo.DimCurrency;
GO

SELECT TOP 10 * FROM bi.vw_FactInternetSales;
SELECT TOP 10 * FROM bi.vw_DimDate;
SELECT TOP 10 * FROM bi.vw_DimProduct;
SELECT TOP 10 * FROM bi.vw_DimCustomer;
SELECT TOP 10 * FROM bi.vw_DimSalesTerritory;
SELECT TOP 10 * FROM bi.vw_DimPromotion;
SELECT TOP 10 * FROM bi.vw_DimCurrency;

