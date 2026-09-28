#1. What is the churn rate by gender?

use ibm_dataset_analysis;
select demographics.gender,count(status.churn_value) as churned_customers
from demographics join status 
on demographics.customer_id=status.customer_id
where status.churn_value=1
group by demographics.gender 
order by churned_customers desc;

#2. Which age groups have the highest number of churned customers?

select d.age,count(st.churn_value) as churned_customers
from demographics d join status st
on d.customer_id=st.customer_id
where st.churn_value=1
group by d.age
order by count(st.churn_value) desc;

#3: Does having dependents affect churn?

SELECT
    d.dependents,
    COUNT(*) AS total_customers,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM demographics d
JOIN status s
    ON d.customer_id = s.customer_id
GROUP BY d.dependents;

#4: How does marital status relate to churn?

SELECT
    d.married,
    COUNT(*) AS total_customers,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM demographics d
JOIN status s
    ON d.customer_id = s.customer_id
GROUP BY d.married;

#5: Which internet service type has higher churn?

SELECT
    sv.internet_type,
    COUNT(*) AS total_customers,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM services sv
JOIN status s
    ON sv.customer_id = s.customer_id
GROUP BY sv.internet_type
ORDER BY churn_rate DESC;

#6: Does having online security relate to churn?

SELECT
    sv.online_security,
    COUNT(*) AS total_customers,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM services sv
JOIN status s
    ON sv.customer_id = s.customer_id
GROUP BY sv.online_security
ORDER BY churn_rate DESC;

#7: Which combination of services has different churn levels?

SELECT
    sv.internet_service,
    sv.online_security,
    sv.online_backup,
    COUNT(*) AS total_customers,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM services sv
JOIN status s
    ON sv.customer_id = s.customer_id
GROUP BY
    sv.internet_service,
    sv.online_security,
    sv.online_backup
ORDER BY churn_rate DESC;

#8: How does the marketing offer relate to churn?

SELECT
    sv.offer,
    COUNT(*) AS total_customers,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM services sv
JOIN status s
    ON sv.customer_id = s.customer_id
GROUP BY sv.offer
ORDER BY churn_rate DESC;

#9: How does revenue differ across customer segments?

SELECT
    d.married,
    COUNT(*) AS total_customers,
    ROUND(SUM(sv.total_revenue), 2) AS total_revenue,
    ROUND(AVG(sv.total_revenue), 2) AS average_revenue
FROM demographics d
JOIN services sv
    ON d.customer_id = sv.customer_id
GROUP BY d.married
ORDER BY total_revenue DESC;

#10: How much revenue comes from churned and non-churned customers?

SELECT
    s.customer_status,
    COUNT(*) AS total_customers,
    ROUND(SUM(sv.total_revenue), 2) AS total_revenue,
    ROUND(AVG(sv.total_revenue), 2) AS average_revenue
FROM status s
JOIN services sv
    ON s.customer_id = sv.customer_id
GROUP BY s.customer_status
ORDER BY total_revenue DESC;

#11: Which cities generate the most revenue?

SELECT
    l.state,
    l.city,
    COUNT(*) AS total_customers,
    ROUND(SUM(sv.total_revenue), 2) AS total_revenue
FROM location l
JOIN services sv
    ON l.customer_id = sv.customer_id
GROUP BY
    l.state,
    l.city
ORDER BY total_revenue DESC;

#Q12 : Population vs Customers/Revenue

select p.zip_code,p.population,count(sv.customer_id) as customer_id,sum(sv.total_revenue) as total_revenue
from services sv join location l on sv.customer_id=l.customer_id
join population p on l.zip_code=p.zip_code group by p.zip_code 
order by sum(sv.total_revenue) desc;

#Q13 — High-Revenue / High-Churn Segments

select sv.internet_type,sv.contract,sum(sv.total_revenue) as total_revenue,sum(st.churn_score) as churn_score
from services sv join status st on
sv.customer_id=st.customer_id
group by internet_type,contract
order by sum(sv.total_revenue) desc;

#Q14 — Rank cities by Revenue

select l.state,l.city,sum(sv.total_revenue) as total_revenue,
rank()over( order by sum(sv.total_revenue) desc) as City_rank 
from location l join services sv on l.customer_id=sv.customer_id
group by l.state,l.city order by city_rank;

#15: How do service characteristics relate to revenue and churn?

SELECT
    sv.internet_type,
    COUNT(*) AS total_customers,
    ROUND(SUM(sv.total_revenue), 2) AS total_revenue,
    ROUND(AVG(sv.total_revenue), 2) AS average_revenue,
    SUM(s.churn_value) AS churned_customers,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM services sv
JOIN status s
    ON sv.customer_id = s.customer_id
GROUP BY sv.internet_type
ORDER BY total_revenue DESC;

#16: How do geographic areas differ in service performance?

SELECT
    l.state,
    sv.internet_service,
    COUNT(*) AS total_customers,
    ROUND(SUM(sv.total_revenue), 2) AS total_revenue,
    ROUND(AVG(sv.total_revenue), 2) AS average_revenue,
    ROUND(AVG(s.churn_value) * 100, 2) AS churn_rate
FROM location l
JOIN services sv
    ON l.customer_id = sv.customer_id
JOIN status s
    ON l.customer_id = s.customer_id
GROUP BY
    l.state,
    sv.internet_service
ORDER BY
    l.state,
    total_revenue DESC;
    
#Q17 — High-Churn + Low-Revenue Geography

select l.city,count(sv.customer_id) as customer_count,sum(sv.total_revenue) as total_revenue,sum(st.churn_score) as churn_score
from location l join services sv on l.customer_id=sv.customer_id join status st on sv.customer_id=st.customer_id
group by l.city order by sum(sv.total_revenue) desc,sum(st.churn_score) asc;

#Q18 — Combined Customer Churn Profile

select d.customer_id as customers,d.gender,d.age,l.city,
sv.internet_service,sv.contract,sv.monthly_charge as monthly_charge
,sv.total_revenue,st.churn_label,st.churn_score as churn_score
 from demographics d join location l on d.customer_id=l.customer_id
join services sv on l.customer_id=sv.customer_id join status st on sv.customer_id=st.customer_id 
where st.churn_label='Yes'
order by churn_score desc;