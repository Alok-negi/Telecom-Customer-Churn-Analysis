# Telecom Customer Churn Analysis

End‑to‑end churn analysis of a telecom dataset using **SQL**, **Python** and **Power BI**.  
Goal: understand churn drivers, quantify revenue loss, identify high‑risk customers, and suggest actions.

## Project Structure

- `data/raw/` – original CSVs (`demographics`, `location`, `services`, `population`, `status`)
- `data/processed/customer_master.csv` – final joined table (1 row per customer)
- `sql/telco_SQL_script.sql` – create `customer_master` + first churn queries
- `python/churn_analysis.ipynb` – EDA, feature engineering, high‑risk segment definition
- `powerbi/churn_dashboard.pbix` – interactive 4‑page dashboard

## What I Did

- Joined 5 raw tables in SQL into `customer_master`, then calculated churn rate, revenue at risk, segment‑level churn (contract, tenure, satisfaction, price band, city, internet type).
- Used Python (Pandas/Matplotlib) for EDA and created `tenure_group` and `cltv_group`, and a **high‑value, low‑satisfaction, still‑active** segment.
- Built a Power BI report with:
  - **Executive Dashboard** – KPIs & churn by contract, tenure, city, satisfaction.
  - **Churn Drivers** – churn reasons, revenue lost by category, tenure & internet type.
  - **Priority Customers** – ~899 high‑value customers at risk (~\$5M CLTV).
  - **Recommendations** – key insights + concrete retention actions.

## How to View

- **Dashboard:** open `powerbi/churn_dashboard.pbix` in Power BI Desktop.
- **SQL:** run `sql/telco_SQL_script.sql` after loading the raw CSVs as tables.
- **Python EDA:** open `python/churn_analysis.ipynb` in Jupyter / VS Code.

## Key Findings (very short)

- Overall churn ≈ **26.5%**, ≈ **\$7.76M** CLTV lost.  
- Highest churn in **Month‑to‑Month, 0–1 year** customers; lowest in **3+ years**.  
- Satisfaction **1–2** ≈ always churn, **4–5** ≈ almost never.  
- Main churn drivers: **Competitor**, **Attitude**, **Dissatisfaction**; ~899 high‑value customers at risk (~\$5M).
