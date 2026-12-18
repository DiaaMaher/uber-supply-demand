# Ride-Hailing Supply-Demand Analysis

An end-to-end data analytics project using **PostgreSQL**, **Python (pandas, SQLAlchemy, seaborn, scikit-learn)**, and **Jupyter Notebook** to diagnose ride request failures, pinpoint supply-demand gaps, and recommend targeted operational fixes[cite: 4, 70].

---

## Business Problem

Only **42.0%** of ride requests on the airport–city route are completed[cite: 54, 60]. The remaining **58.0%** fail due to driver cancellations or no available cars[cite: 60]. Operations needed to know *when*, *where*, and *why* the gap is worst in order to allocate driver incentives effectively rather than spreading budget across the entire day[cite: 4, 62].

---

## Key Findings

1. **Overall completion is low (42.0%).** Out of **6,745 total requests** over 5 days, **2,831** completed (**42.0%**), **2,650** ended with "No Cars Available" (**39.3%**), and **1,264** were cancelled by drivers (**18.7%**)[cite: 54, 60, 62].
2. **Two 5-hour windows drive ~67.2% of all failures.** Airport Evening Rush (**17:00–21:00**, **20.7%** completion) and City Morning Rush (**05:00–09:00**, **28.1%** completion) account for **2,632 of the 3,914 failed requests**[cite: 54, 60, 61, 62].
3. **The two problem windows have different root causes:**
   - **Airport – Evening Rush (17:00–21:00):** *"No Cars Available"* dominates (**1,321** vs. **106** cancellations), pointing to a **supply shortage** when evening flights arrive[cite: 54, 55, 60].
   - **City – Morning Rush (05:00–09:00):** *Driver cancellations* dominate (**820** vs. **385** no-cars), pointing to **driver behavior**—likely avoiding long trips with uncertain return fares[cite: 54, 55, 60].
4. **Peak failure hours:** Hour **18:00** at the Airport (**324** unserved requests out of 405) and hour **08:00** in the City (**262** unserved requests out of 350)[cite: 56, 57, 60].
5. **Predictive confirmation:** A Random Forest classifier using only `request_hour`, `pickup_point`, and `day_name` reached **71.5% accuracy** (`ROC-AUC: 0.725`; 5-fold CV mean **`0.729 ± 0.013`**) compared to a **58.0%** baseline[cite: 75]. Feature importance confirmed `request_hour` (**72.6%**) and `pickup_point` (**23.2%**) dominate, while `day_name` (**4.2%**) adds little[cite: 75].

### Failure Rate Heatmap (Hour × Pickup Point)
![Failure rate heatmap](images/02_failure_heatmap.png)

### Failure Type by Location and Time Slot
![Failure type by location](images/03_failure_type.png)

### Demand vs. Completed Trips
![Demand vs completed trips](images/04_demand_vs_completed.png)

---

## Recommendations & Business Impact

| Target Window | Problem (from data) | Likely Root Cause | Recommended Action | Success Metric |
| :--- | :--- | :--- | :--- | :--- |
| **Airport – Evening Rush** (17:00–21:00) | 1,800 requests, **20.7%** completed (1,321 "No Cars Available") | Supply shortage during peak arrivals | Pre-position drivers 30–60 min before 17:00; add a holding queue or arrival bonus | Lower "No Cars Available" rate |
| **City – Morning Rush** (05:00–09:00) | 1,677 requests, **28.1%** completed (820 cancelled) | Drivers decline/cancel unattractive long trips | Guaranteed return-fare or long-trip bonus; clearer upfront earnings | Lower driver cancellation rate |
| **Off-Peak Hours** (Daytime & Late Night) | Healthy completion (e.g., Airport Morning hits **89.7%**) | Fleet meets demand | Avoid spending incentive budget here | Stable completion without extra spend |

### Scenario Impact Estimate *(Assumes $15 average fare per trip)*
Combined demand in the two peak windows is **3,477 requests** over 5 days (**1,800** Airport Evening + **1,677** City Morning)[cite: 68, 76]. Total unserved revenue across all **3,914** failed requests is roughly **$58,710** over 5 days[cite: 76].

| Completion Lift | Extra Trips (5 days) | Extra Revenue (5 days) | Est. Monthly Revenue\* |
| :--- | :---: | :---: | :---: |
| **+10 pp** (Conservative) | ~348 | ~$5,220 | ~$31,320 |
| **+15 pp** (Base scenario) | ~522 | ~$7,830 | ~$46,980 |
| **+20 pp** (Optimistic) | ~695 | ~$10,425 | ~$62,550 |

*\*Scales 5-day figures ×6 to a 30-day month assuming typical demand. Estimates are scenarios, not guarantees.*

### Pilot Plan
Before rolling out fleet-wide incentives, run a controlled **2-week A/B pilot**—testing return-fare bonuses on half of City Morning dispatches and pre-positioning alerts before 16:30 at the Airport—scaling only where incremental net revenue exceeds incentive cost.

---

## Project Structure

```text
uber-supply-demand/
├── data/                  # Download Kaggle dataset here as uber_requests.csv
├── sql/
│   ├── 01_schema.sql      # Staging table creation
│   ├── 02_cleaning.sql    # Clean table, date standardization, NULL handling, indexes
│   ├── 03_analysis.sql    # Aggregations, CTEs, and window-function queries
│   └── 04_views.sql       # Reusable vw_hourly_demand_supply view
├── notebooks/
│   ├── 01_cleaning.ipynb  # Data cleaning log & validation checks
│   ├── 02_eda.ipynb       # Visual EDA, revenue-lost & impact scenario math
│   └── 03_modeling.ipynb  # Random Forest model, confusion matrix & risk heatmap
├── images/                # Exported PNG charts for this README
├── .env.example           # Environment variable template (no real passwords)
├── .gitignore
├── requirements.txt
└── README.md