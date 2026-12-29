-- Create Database

CREATE DATABASE ChurnDB

-- check dataset
select top 5
*
from ChurnData

-- Total Customers
select
  count(Customer_ID) as Total_Customer
from ChurnData

-- Total Churn Customer

select
  count(Customer_ID) as Total_Churn_Customer
from ChurnData
where churn = 'yes'

-- Churn Rate

select
  Round(SUM(case when churn = 'yes' then 1 else 0 end)*100/
count(Customer_ID),2) as Churn_Rate
from ChurnData

-- Average Monthly Charges

select
  AVG(Monthly_Charges) as Avg_Monthly_Charges
from ChurnData

-- Average Tenure 

select
  AVG(Tenure_Months) as Average_Tenure
from ChurnData

-- Churn by Contract Type

select
    Contract_Type,
    count(*) as churn
from ChurnData
where churn = 'yes'
group by Contract_Type


-- churn by Internet Service

select
    Internet_Service,
    count(Customer_ID) as churn
from ChurnData
where churn = 'yes'
group by Internet_Service


-- churn by State

SELECT
    State,
    COUNT(*) AS Churned_Customers
FROM ChurnData
WHERE Churn = 'yes'
GROUP BY State
ORDER BY Churned_Customers DESC;

-- payment method wise customers

select
    Payment_Method,
    count(*) as customers
from ChurnData
group by Payment_Method

-- subscription type wise customers

select
    Subscription_Type,
    count(*) as customers
from ChurnData
group by Subscription_Type

-- Highest Revenue States

select 
    State,
    sum(Total_Charges) as State_Charges
from ChurnData
group by State
order by State_Charges desc


-- Average Charges by Contract

select
    Contract_Type,
    AVG(Monthly_Charges) as Average_Charges
from ChurnData
group by Contract_Type

-- senior Citizens Churn

select
    Senior_Citizen,
    count(*) as churn
from ChurnData
where Churn = 'yes'
group by Senior_Citizen
order by churn desc

-- top 10 high value customers
select top 10
    Customer_Name,
    Customer_Value
from ChurnData
order by Customer_Value desc

-- Which contract type has the highest customer churn rate?

select Top 1
    Contract_Type,
    ROUND(SUM(case when Churn = 'yes' then 1 else 0 end  )*100/count(*),2) as chrun_Rate
from ChurnData
group by Contract_Type
order by chrun_Rate desc 

-- Which subscription type has the highest churn rate?

select Top 1
    Subscription_Type,
    ROUND(SUM(case when Churn = 'yes' then 1 else 0 end  )*100/count(*),2) as chrun_Rate
from ChurnData
group by Subscription_Type
order by chrun_Rate desc 

-- Which internet service has the highest customer churn rate?

select Top 1
    Internet_Service,
    ROUND(SUM(case when Churn = 'yes' then 1 else 0 end  )*100/count(*),2) as chrun_Rate
from ChurnData
group by Internet_Service
order by chrun_Rate desc

-- Which payment method is most commonly used by churned customers?

select Top 1
    Payment_Method,
    count(*) as churned_Customers
from ChurnData
where churn = 'yes'
group by Payment_Method
order by churned_Customers desc

-- Which state has the highest customer churn rate?

select Top 1
    State,
    ROUND(SUM(case when Churn = 'yes' then 1 else 0 end  )*100/count(*),2) as chrun_Rate
from ChurnData
group by State
order by chrun_Rate desc

-- Are senior citizens more likely to churn than non-senior citizens?

select
    Senior_Citizen,
    count(*) as churned_Customers
from ChurnData
where churn = 'yes'
group by Senior_Citizen
order by churned_Customers desc

-- . Do customers without tech support have a higher churn rate?

select 
    Tech_Support,
    ROUND(SUM(case when Churn = 'yes' then 1 else 0 end  )*100/count(*),2) as chrun_Rate
from ChurnData
group by Tech_Support
order by chrun_Rate desc


-- During which tenure group do customers churn the most?

select Top 1
    Tenure_Group,
    ROUND(SUM(case when Churn = 'yes' then 1 else 0 end  )*100/count(*),2) as chrun_Rate
from ChurnData
group by Tenure_Group
order by chrun_Rate desc 

-- Which customer segment has the highest average monthly charges?

select
    Subscription_Type,
    COUNT(Customer_ID) AS Total_Customers,
    ROUND(AVG(Monthly_Charges ),2) as Average_Monthly_Charges
from ChurnData
group by Subscription_Type
order by Average_Monthly_Charges desc