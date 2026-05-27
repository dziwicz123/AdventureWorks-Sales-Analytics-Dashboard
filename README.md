# AdventureWorks Sales Analytics Dashboard

Projekt przedstawia interaktywny dashboard sprzedażowy wykonany w **Microsoft Power BI** na podstawie hurtowni danych **AdventureWorksDW2025**.

Dashboard został podłączony bezpośrednio do bazy danych SQL Server. Dane zostały przygotowane za pomocą widoków SQL, a następnie wykorzystane w Power BI do stworzenia modelu danych, miar DAX oraz interaktywnych wizualizacji.

Repozytorium projektu: **AdventureWorks-Sales-Analytics-Dashboard**

---

## Cel projektu

Celem projektu było stworzenie kompletnego raportu Business Intelligence, który pozwala analizować sprzedaż, produkty, klientów oraz trendy czasowe na podstawie danych z hurtowni AdventureWorksDW2025.

Dashboard umożliwia analizę między innymi:

- całkowitej sprzedaży,
- zysku brutto,
- marży brutto,
- liczby zamówień,
- liczby klientów,
- średniej wartości zamówienia,
- sprzedaży według kraju,
- sprzedaży według kategorii i podkategorii produktów,
- produktów o najniższej marży,
- struktury klientów,
- sezonowości sprzedaży,
- zmian sprzedaży rok do roku.

---

## Wykorzystane technologie

- Microsoft Power BI
- SQL Server
- AdventureWorksDW2025
- SQL
- DAX
- Power Query
- GitHub

---

## Źródło danych

W projekcie wykorzystano bazę danych **AdventureWorksDW2025**.

Jest to przykładowa hurtownia danych firmy Microsoft, często wykorzystywana do nauki modelowania danych, analizy biznesowej i raportowania BI.

Dashboard został podłączony bezpośrednio do bazy danych SQL Server. Na potrzeby raportu utworzono własne widoki SQL w schemacie `bi`, które upraszczają strukturę danych i przygotowują ją do analizy w Power BI.

---

## Model danych

Dane zostały przygotowane w formie modelu analitycznego opartego na tabeli faktów sprzedaży oraz tabelach wymiarów.

Główna tabela faktów:

- `FactInternetSales`

Główne tabele wymiarów:

- `DimDate`
- `DimCustomer`
- `DimProduct`
- `DimProductSubcategory`
- `DimProductCategory`
- `DimSalesTerritory`
- `DimPromotion`
- `DimCurrency`

Przykładowy układ modelu danych:

![Database Model](images/database-model.png)

---

## Struktura dashboardu

Raport składa się z czterech głównych stron:

1. **Executive Summary**
2. **Product Analysis**
3. **Customer Analysis**
4. **Time Analysis**

Każda strona zawiera filtry umożliwiające analizę danych według:

- roku,
- kategorii produktu,
- kraju sprzedaży.

---

## 1. Executive Summary

Strona **Executive Summary** prezentuje najważniejsze wskaźniki biznesowe w jednym widoku.

Zawiera między innymi:

- Total Sales,
- Gross Profit,
- Gross Margin %,
- Total Orders,
- Total Customers,
- Average Order Value,
- sprzedaż według kraju,
- sprzedaż według kategorii produktu,
- trend sprzedaży w czasie,
- Top 10 produktów według sprzedaży.

![Executive Summary](images/executive-summary.png)

---

## 2. Product Analysis

Strona **Product Analysis** skupia się na analizie produktów, kategorii oraz marży.

Zawiera między innymi:

- sprzedaż według kategorii produktu,
- sprzedaż według podkategorii produktu,
- udział kategorii w sprzedaży,
- analizę marży brutto,
- tabelę produktów o niskiej marży.

![Product Analysis](images/product-analysis.png)

---

## 3. Customer Analysis

Strona **Customer Analysis** przedstawia analizę klientów oraz ich wpływu na sprzedaż.

Zawiera między innymi:

- liczbę klientów,
- liczbę zamówień,
- średnią wartość zamówienia,
- sprzedaż według kraju klienta,
- sprzedaż według płci,
- sprzedaż według poziomu wykształcenia.

![Customer Analysis](images/customer-analysis.png)

---

## 4. Time Analysis

Strona **Time Analysis** służy do analizy sprzedaży w czasie.

Zawiera między innymi:

- Sales YTD,
- Sales Previous Year,
- Sales YoY %,
- sezonowość sprzedaży według miesięcy,
- sprzedaż miesięczną według lat,
- tabelaryczne porównanie sprzedaży rok do roku.

![Time Analysis](images/time-analysis.png)

---

## Przykładowe miary DAX

W projekcie wykorzystano miary DAX do obliczania najważniejszych wskaźników biznesowych.

### Total Sales

```DAX
Total Sales = 
SUM(bi_vw_FactInternetSales[SalesAmount])
```

### Gross Profit

```DAX
Gross Profit = 
SUM(bi_vw_FactInternetSales[GrossProfit])
```

### Gross Margin %

```DAX
Gross Margin % = 
DIVIDE([Gross Profit], [Total Sales])
```

### Average Order Value

```DAX
Average Order Value = 
DIVIDE([Total Sales], [Total Orders])
```

### Sales Previous Year

```DAX
Sales Previous Year = 
CALCULATE(
    [Total Sales],
    SAMEPERIODLASTYEAR(bi_vw_DimDate[FullDate])
)
```

### Sales YoY %

```DAX
Sales YoY % = 
DIVIDE(
    [Total Sales] - [Sales Previous Year],
    [Sales Previous Year]
)
```

---

## Przygotowanie danych w SQL

Na potrzeby raportu utworzono widoki SQL w schemacie `bi`.

Przykładowy widok faktów sprzedaży:

```SQL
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
```

Widoki zostały następnie zaimportowane do Power BI i wykorzystane do stworzenia modelu danych oraz wizualizacji.

---

## Najważniejsze funkcje dashboardu

- Interaktywne filtry dla roku, kategorii produktu i kraju.
- Nawigacja między stronami raportu.
- Karty KPI z najważniejszymi wskaźnikami.
- Analiza sprzedaży według produktów, klientów i regionów.
- Analiza trendów czasowych i sezonowości.
- Porównanie sprzedaży rok do roku.
- Identyfikacja produktów o niskiej marży.
- Spójny układ wizualny przygotowany pod prezentację portfolio.

---

## Struktura repozytorium

Przykładowa struktura projektu:

```text
AdventureWorks-Sales-Analytics-Dashboard/
│
├── README.md
├── AdventureWorks Sales Analytics Dashboard.pbix
├── bi_project.sql
│
└── images/
    ├── executive-summary.png
    ├── product-analysis.png
    ├── customer-analysis.png
    ├── time-analysis.png
    └── database-model.png
```

---

## Jak uruchomić projekt

1. Pobierz lub przywróć bazę danych **AdventureWorksDW2025** w SQL Server.
2. Uruchom skrypt SQL `bi_project.sql`, aby utworzyć widoki w schemacie `bi`.
3. Otwórz plik Power BI `AdventureWorks Sales Analytics Dashboard.pbix`.
4. W razie potrzeby zmień źródło danych w Power BI:

```text
Transform data → Data source settings → Change Source
```

5. Odśwież dane w raporcie:

```text
Home → Refresh
```

---

## Wnioski biznesowe

Na podstawie dashboardu można zauważyć, że:

- największy udział w sprzedaży mają produkty z kategorii **Bikes**,
- sprzedaż osiągnęła najwyższy poziom w roku 2013,
- główne rynki sprzedaży to między innymi **United States** oraz **Australia**,
- część produktów generuje niską marżę i wymaga dodatkowej analizy,
- analiza klientów pozwala porównać sprzedaż według kraju, płci oraz poziomu wykształcenia.

---

## Autor

**Michał Dziwisz**  
GitHub: [dziwicz123](https://github.com/dziwicz123)

---

## Status projektu

Projekt ukończony jako dashboard portfolio BI.

Może zostać dalej rozwijany o dodatkowe analizy, takie jak:

- prognozowanie sprzedaży,
- analiza koszyka zakupowego,
- segmentacja klientów,
- analiza rentowności produktów,
- bardziej rozbudowane porównania rok do roku.
