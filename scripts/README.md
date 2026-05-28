# Enterprise Software Asset Management (SAM) Compliance Pipeline

An end-to-end data analytics and engineering pipeline that integrates a live cloud database with an executive compliance dashboard to identify software licensing compliance deficits and quantify financial risk exposure.

## 🚀 Architecture Overview
- **Backend Database:** Cloud-hosted **Supabase (PostgreSQL)** managing enterprise assets, active software discovery scan logs, and contract license entitlements.
- **Data Modeling & ETL:** **Power Query** used to normalize vendor text strings and enforce data integrity over a Star Schema (1:Many relationships).
- **Analytics & BI Canvas:** **Power BI Desktop** utilizing custom **DAX measures** to dynamically calculate active deployments, seat variances, and total financial liability fines.

## 📊 Key Insights Delivered
- Automatically flags license deficits (e.g., Oracle Database licensing breaches).
- Calculates real-time financial risk exposure using scalar and iterative DAX programming (`SUMX`).
- Implements conditional formatting alerts to trigger compliance workflow reviews.

## 📁 Repository Structure
- `scripts/`: Contains the SQL scripts used to initialize the cloud architecture tables.
- `bi_reports/`: Contains the compiled `.pbix` Power BI template file connected to the cloud database provider.

## 🛠️ How to run the report
1. Open the file in `bi_reports/Enterprise_SAM_Dashboard.pbix` using Power BI Desktop.
2. Ensure you update the PostgreSQL database connection parameters with your personal valid cloud database credentials if prompted.