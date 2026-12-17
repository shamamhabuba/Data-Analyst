**Beverage Sales & Revenue Analytics — Power BI Dashboard**
Power BI Badge Status Category

**Project Overview**
An interactive Microsoft Power BI business intelligence dashboard built to evaluate beverage sales performance, pricing dynamics, and revenue trends across multiple regions, time periods, and product lines.

This report consolidates transactional sales records, unit cost/pricing metrics, and calendar dimensions into an intuitive executive view—enabling stakeholders to quickly track total volume, analyze brand market share, and spot seasonal or weekday demand patterns.

Key Features & Visuals
1. Executive KPI Cards
Total Units Sold (2M): High-level volume tracker across all selected regions and brands.
Average Price per Unit (0.45): Overall unit pricing benchmark.
Company / Product Line Price Summaries: Individual unit price cards highlighting key beverage lines (BevCo at 28.30, DreamCo at 8.50, and FizzySip at 47.30).
2. Interactive Slicers & Filtering
Top-Level Slicers: Instant slice-and-dice filtering by Division, District, and Beverage Brand.
Report-Level Filters Pane: Granular multi-select filtering across brands (including Coca-Cola, Dasani Water, Diet Coke, Fanta, Powerade, and Sprite) and specific districts (such as Bagerhat).
3. Trend & Brand Performance Charts
Total Revenue by Month (Line Chart): Tracks monthly revenue fluctuations to identify peak seasons and dips across the year.
Total Revenue by Weekday (Line Chart): Highlights day-of-week sales momentum to optimize inventory restocking and promotional timing.
Total Revenue by Beverage Brand (Donut Chart & Scatter/Dot Plot): Compares revenue contribution and distribution across individual beverage brands.
Data Model & Schema
**The Power BI data model is structured into three logical tables/groups:**

Table / Group	Key Fields	Description
Cost & Metrics	Average Price per Unit, Beverage Brand, Production Cost, Total Profit, Total Revenue, Total Units Sold	Core calculated measures and aggregated financial/cost metrics.
Data (Fact Table)	Beverage Brand, Cost per Unit, Date, District, Division, Month, Price per Unit, Retailer, Retailer ID, Units Sold	Granular transaction-level retail sales and distribution records.
Dates (Calendar)	Date, Month, Weekday, Year	Time-intelligence attributes supporting monthly and weekday trend analysis.
Sample DAX Measures
**Below are core DAX formulas aligned with the KPIs and visuals in the report:**

Total Revenue = SUM('Data'[Total Revenue])

Total Units Sold = SUM('Data'[Units Sold])

Average Price per Unit = AVERAGE('Data'[Price per Unit])

Total Profit = [Total Revenue] - SUMX('Data', 'Data'[Units Sold] * 'Data'[Cost per Unit])

Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)
