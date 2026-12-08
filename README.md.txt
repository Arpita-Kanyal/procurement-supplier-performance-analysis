# Procurement & Supplier Performance Analysis

An end-to-end procurement analytics project using **Microsoft Excel, SQL (SQLite), and Power BI** to analyse procurement spending, evaluate supplier performance, and identify delivery-related risks.

## Project Overview

This project analyses 400 procurement records to understand spending patterns, supplier reliability, category-wise expenditure, and regional performance.

The objective is to transform raw procurement data into meaningful business insights that can support better supplier evaluation and procurement decision-making.

## Dataset Overview

| Metric | Details |
|---|---:|
| Purchase Order Records | 400 |
| Suppliers | 12 |
| Product Categories | 6 |
| Products | 24 |
| Analysis Period | January–October 2026 |

## Tools & Technologies

- **Microsoft Excel:** Data analysis, PivotTables, advanced formulas, interactive lookup, and dashboard development.
- **SQLite:** Data validation, aggregations, supplier analysis, performance classification, and window functions.
- **Power BI:** DAX measures, interactive slicers, KPI cards, and data visualisations.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Procurement Spend | ₹30.84 Million |
| Total Purchase Orders | 400 |
| Average PO Value | ₹77,109.17 |
| On-Time Delivery Rate | 88.25% |
| Average Delivery Delay | 0.57 Days |

## Key Business Insights

### 1. Supplier Performance
- Jupiter Electronics was the highest-spend supplier, contributing 27.95% of total procurement spend.
- Jupiter Electronics also achieved 100% on-time delivery.
- Global Maintenance Hub recorded the lowest on-time delivery rate at 75.56%.

### 2. Procurement Category Analysis
- IT Equipment accounted for 45.84% of total procurement spending.
- Packaging represented the smallest spending share at 2.73%.
- Raw Materials recorded the highest number of purchase orders, with 86 records.

### 3. Regional Analysis
- North recorded the highest procurement spend at approximately ₹8.24 million.
- West had the highest purchase order volume, with 116 records.
- East achieved the highest on-time delivery rate at 93.55%.
- North recorded the lowest regional on-time delivery rate at 82.98%.

### 4. Supplier Risk Identification

Four suppliers had procurement spending above ₹1 million and on-time delivery below 90%:

- Global Maintenance Hub
- Metro Commercial Supplies
- FastTrack Components
- Kinetic Tools & Hardware

These suppliers may require closer performance monitoring.

## Excel Analysis

The Excel workbook includes:

- Supplier, category, product, buyer, regional, and monthly analysis.
- Procurement dashboard with KPI cards and charts.
- Supplier spend ranking and performance classification.
- Interactive supplier lookup using XLOOKUP.
- Dynamic analysis using FILTER, SORTBY, TAKE, and SEQUENCE.
- Multi-condition analysis using SUMPRODUCT.

## SQL Analysis

The SQL analysis includes:

- Data quality validation.
- Procurement spend and category analysis.
- Supplier spend contribution.
- Supplier delivery performance.
- Buyer and regional performance.
- High-value purchase order identification.
- Supplier performance classification using CASE WHEN.
- Supplier spend ranking using the RANK() window function.
- Identification of suppliers requiring attention.

## Power BI Dashboard

The interactive dashboard provides:

- Procurement KPI cards.
- Procurement spend by category (Treemap).
- Monthly procurement spend and PO trend (Combo Chart).
- Supplier spend vs delivery performance (Scatter Plot).
- Regional procurement spend (Clustered Bar Chart).
- Interactive filters for category, supplier, region, and buyer.
### Dashboard Preview

![Procurement Dashboard](05_Documentation/Procurement_Dashboard.png)

## Project Structure

```text
Procurement & Supplier Performance Analysis/
│
├── 01_Data/
│   └── Procurement_Raw_Data.csv
│
├── 02_Excel/
│   └── Procurement_Supplier_Performance_Analysis.xlsx
│
├── 03_SQL/
│   ├── Procurement_Supplier_Performance_Analysis.sql
│   ├── procurement_supplier_analysis.db
│   └── Procurement_Supplier_Performance_Analysis.sqbpro
│
├── 04_PowerBI/
│   └── Procurement_Supplier_Performance_Dashboard.pbix
│
└── 05_Documentation/
    └── Project_Insights.txt
```

## Project Outcome

This project demonstrates an end-to-end analytical workflow, from data validation and transformation to business analysis and interactive dashboard development.

It highlights procurement spending patterns, supplier delivery performance, and potential supplier risks to support data-driven procurement decisions.
