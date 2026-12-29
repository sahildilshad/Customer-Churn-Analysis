# Telecom Customer Churn & Retention Analysis

##  Project Overview
This project focuses on analyzing customer churn in the telecom industry to understand why customers leave the company and identify factors affecting customer retention.

Using **Python, SQL Server, and Power BI**, I analyzed customer data, performed data cleaning, explored churn patterns, and created an interactive dashboard to generate meaningful business insights.

##  Project Objectives
- Analyze overall customer churn rate.
- Identify customer segments with higher churn rates.
- Understand the impact of contract types on customer churn.
- Analyze churn based on internet services and payment methods.
- Identify customer retention opportunities.

##  Tools & Technologies
- **Python:** Data analysis and exploring churn patterns.
- **SQL Server:** Data cleaning, data validation, and SQL queries.
- **Power BI:** Interactive dashboard and data visualization.
- **DAX:** Creating KPIs and calculating churn metrics.

##  Dataset Overview
- Total Customers: 7,043
- Total Columns: 21
- Churned Customers: 1,869
- Customers Retained: 5,174

Data quality checks were performed, and 11 missing values in the TotalCharges column were handled by replacing them with 0 because those customers had zero tenure.

##  Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Customers Stayed | 5,174 |
| Overall Churn Rate | 26.54% |
| Month-to-Month Customers | 3,875 |

##  Key Business Insights

### 1. Churn by Contract Type
- Month-to-Month Contract: 42.71% churn rate.
- One-Year Contract: 11.27% churn rate.
- Two-Year Contract: 2.83% churn rate.

**Insight:** Customers with month-to-month contracts have a significantly higher churn rate compared to customers with long-term contracts.

### 2. Churn by Internet Service
- Fiber Optic: 41.89%
- DSL: 18.96%
- No Internet Service: 7.40%

**Insight:** Fiber Optic customers show the highest churn rate among internet service categories.

### 3. Churn by Payment Method
- Electronic Check: 45.29%
- Mailed Check: 19.11%
- Bank Transfer (Automatic): 16.71%
- Credit Card (Automatic): 15.24%

**Insight:** Customers using Electronic Check have the highest churn rate.

### 4. Churn by Paperless Billing
- Paperless Billing – Yes: 33.57%
- Paperless Billing – No: 16.33%

**Insight:** Customers using paperless billing have a higher churn rate than customers who do not use it.

### 5. Churn by Tech Support
- No Tech Support: 41.64%
- Yes Tech Support: 15.17%
- No Internet Service: 7.40%

**Insight:** Customers without technical support have a considerably higher churn rate.

##  Power BI Dashboard Features
- Interactive KPI cards.
- Contract-based churn analysis.
- Internet service churn analysis.
- Payment method analysis.
- Paperless billing analysis.
- Tech support churn analysis.
- Interactive slicers for Contract, Internet Service, Payment Method, and Gender.

##  Business Recommendations
- Encourage month-to-month customers to choose long-term contracts.
- Investigate service quality issues among Fiber Optic customers.
- Review customer experience with Electronic Check payments.
- Improve technical support availability.
- Develop targeted customer retention strategies for high-risk customer segments.

##  Conclusion
This project helped me understand customer churn patterns and identify customer segments with higher churn rates.

The analysis highlights contract type, internet service, payment method, paperless billing, and technical support as important factors associated with customer churn.

By using Python, SQL Server, and Power BI, I transformed raw customer data into meaningful insights that can support data-driven business decisions.

---

**Project Type:** Data Analytics | **Domain:** Telecom Industry

**Tools:** Python | SQL Server | Power BI | DAX
