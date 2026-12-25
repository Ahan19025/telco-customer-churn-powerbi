# Telco Customer Churn & Revenue Analysis

![Dashboard Preview](dashboard_preview.png)

## 1. Project Overview
An end-to-end data analytics project built to identify the primary drivers of customer churn, quantify monthly revenue at risk, and provide actionable retention strategies for a telecommunications provider. The workflow spans data auditing and cleaning in **MySQL**, metric modeling with **DAX**, and interactive visualization in **Power BI**.

---

## 2. Executive KPI Summary
| Metric | Value | Business Context |
| :--- | :--- | :--- |
| **Total Customers** | **7,043** | Complete active and churned customer base |
| **Churned Customers** | **1,869** | Customers who exited the service |
| **Overall Churn Rate** | **26.54%** | Share of total customer base lost |
| **Monthly Revenue Lost** | **$139.13K** | Direct recurring monthly revenue impact |

---

## 3. Key Analytical Insights
* **Contract Type Drives Churn:** Customers on **Month-to-month** contracts churn at **42.71%**, compared to **11.27%** for **One year** contracts and just **2.83%** for **Two year** contracts.
* **Payment Method Risk:** **Electronic check** users have the highest churn rate at **45.29%**—nearly **2.8x higher** than automatic payment methods (**Bank transfer:** 16.71%, **Credit card:** 15.24%).
* **Internet Service Disparity:** **Fiber optic** subscribers churn at **41.89%**, more than double the rate of **DSL** users (**18.96%**) and over 5x higher than customers without internet service (**7.40%**).
* **Lifecycle Vulnerability:** Churn peaks sharply within the **first 12 months** of tenure before declining and stabilizing among long-term customers (24+ months).

---

## 4. Business Recommendations
1. **Convert Month-to-Month Users:** Offer targeted renewal discounts, loyalty perks, or bundled savings to transition high-risk monthly customers into 1-year or 2-year commitments.
2. **Drive Auto-Pay Adoption:** Introduce small monthly billing credits to migrate **Electronic check** users to automatic bank transfers or credit card payments.
3. **Strengthen First-Year Onboarding:** Implement proactive check-ins, onboarding support, and service quality monitoring during months 1–12—prioritizing new **Fiber optic** subscribers.

---

## 5. Technical Architecture & Tools
* **Database & SQL:** MySQL (`telco_churn_db`) for data auditing, cleaning, and exploratory churn analysis.
* **Data Modeling & DAX:** Dedicated `_Measures` table in Power BI featuring formatted KPIs (`Total Customers`, `Churned Customers`, `Churn Rate %`, `Monthly Revenue Lost`, `Avg Monthly Charge`).
* **Visualization & UX:** Power BI Desktop featuring exact KPI precision, insight-driven chart titles, high-contrast executive styling (`#F3F4F6` canvas with white cards), and interactive tile slicers (**Contract**, **InternetService**, and **Senior Citizen Status**).

---

## 6. Repository Structure
| File | Description |
| :--- | :--- |
| `01_data_audit_cleaning.sql` | SQL queries for data quality auditing, type checks, and cleaning |
| `02_churn_analysis.sql` | Analytical SQL queries exploring churn drivers and revenue impact |
| `telco_churn.csv` | Raw Telco Customer Churn dataset |
| `Telco_Churn_Dashboard.pbix` | Interactive Power BI Desktop report file |
| `dashboard_preview.png` | High-resolution preview image of the final dashboard |
| `README.md` | Project documentation, insights, and business recommendations |

---

## 7. How to Use This Project
1. Clone or download this repository.
2. Review `01_data_audit_cleaning.sql` and `02_churn_analysis.sql` in MySQL Workbench to inspect the database preparation and analytical queries.
3. Open `Telco_Churn_Dashboard.pbix` in **Power BI Desktop** to interact with the filters and explore churn patterns across customer segments.
