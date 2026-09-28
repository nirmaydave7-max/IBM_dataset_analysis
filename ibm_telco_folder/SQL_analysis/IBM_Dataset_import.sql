USE IBM_dataset_analysis;
CREATE TABLE demographics (
    customer_id VARCHAR(50),
    record_count INT,
    gender VARCHAR(20),
    age INT,
    under_30 VARCHAR(10),
    senior_citizen VARCHAR(10),
    married VARCHAR(10),
    dependents VARCHAR(10),
    number_of_dependents INT
);
LOAD DATA LOCAL INFILE "C:/Users/ADMIN/Desktop/ibm_telco_folder/CSV files/Telco_customer_churn_demographics.csv"
INTO TABLE demographics
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(customer_id,@record_count,gender,@age,under_30,senior_citizen,married,dependents,@number_of_dependents)
SET record_count=NULLIF(TRIM(@record_count),''),
    age=NULLIF(TRIM(@age),''),
    number_of_dependents=NULLIF(TRIM(@number_of_dependents),'');
select*from demographics;
CREATE TABLE location (
location_id varchar(100),
    customer_id VARCHAR(100),
    record_count INT,
    country VARCHAR(100),
    state VARCHAR(100),
    city VARCHAR(150),
    zip_code VARCHAR(10),
    lat_long VARCHAR(50),
    latitude DECIMAL(12,8),
    longitude DECIMAL(12,8)
);
LOAD DATA LOCAL INFILE "C:/Users/ADMIN/Desktop/ibm_telco_folder/Telco_customer_churn_location.csv"
INTO TABLE location
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(location_id,customer_id,@record_count,country,state,city,zip_code,lat_long,@latitude,@longitude)
SET record_count=NULLIF(TRIM(@record_count),''),
    latitude=NULLIF(TRIM(@latitude),''),
    longitude=NULLIF(TRIM(@longitude),'');
CREATE TABLE population (
    population_id INT,
    zip_code VARCHAR(10),
    population INT
);
LOAD DATA LOCAL INFILE "C:/Users/ADMIN/Desktop/ibm_telco_folder/CSV files/Telco_customer_churn_population.csv"
INTO TABLE population
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@population_id,@zip_code,@population)
SET population_id=NULLIF(TRIM(@population_id),''),
    zip_code=NULLIF(TRIM(@zip_code),''),
    population=NULLIF(TRIM(@population),'');
show warnings;
select count(*) from population;

CREATE TABLE services (
    service_id VARCHAR(50),
    customer_id VARCHAR(50),
    record_count INT,
    quarter VARCHAR(10),
    referred_a_friend VARCHAR(20),
    number_of_referrals INT,
    tenure_in_months INT,
    offer VARCHAR(50),
    phone_service VARCHAR(20),
    avg_monthly_long_distance_charges DECIMAL(12,2),
    multiple_lines VARCHAR(20),
    internet_service VARCHAR(20),
    internet_type VARCHAR(50),
    avg_monthly_gb_download INT,
    online_security VARCHAR(20),
    online_backup VARCHAR(20),
    device_protection_plan VARCHAR(20),
    premium_tech_support VARCHAR(20),
    streaming_tv VARCHAR(20),
    streaming_movies VARCHAR(20),
    streaming_music VARCHAR(20),
    unlimited_data VARCHAR(20),
    contract VARCHAR(50),
    paperless_billing VARCHAR(20),
    payment_method VARCHAR(50),
    monthly_charge DECIMAL(12,2),
    total_charges DECIMAL(14,2),
    total_refunds DECIMAL(14,2),
    total_extra_data_charges DECIMAL(14,2),
    total_long_distance_charges DECIMAL(14,2),
    total_revenue DECIMAL(14,2)
);
LOAD DATA LOCAL INFILE "C:/Users/ADMIN/Desktop/ibm_telco_folder/Telco_customer_churn_services.csv"
INTO TABLE services
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    service_id,
    customer_id,
    @record_count,
    quarter,
    referred_a_friend,
    @number_of_referrals,
    @tenure_in_months,
    offer,
    phone_service,
    @avg_monthly_long_distance_charges,
    multiple_lines,
    internet_service,
    internet_type,
    @avg_monthly_gb_download,
    online_security,
    online_backup,
    device_protection_plan,
    premium_tech_support,
    streaming_tv,
    streaming_movies,
    streaming_music,
    unlimited_data,
    contract,
    paperless_billing,
    payment_method,
    @monthly_charge,
    @total_charges,
    @total_refunds,
    @total_extra_data_charges,
    @total_long_distance_charges,
    @total_revenue
)
SET
    record_count = NULLIF(TRIM(@record_count), ''),
    number_of_referrals = NULLIF(TRIM(@number_of_referrals), ''),
    tenure_in_months = NULLIF(TRIM(@tenure_in_months), ''),
    avg_monthly_long_distance_charges =
        NULLIF(TRIM(@avg_monthly_long_distance_charges), ''),
    avg_monthly_gb_download =
        NULLIF(TRIM(@avg_monthly_gb_download), ''),
    monthly_charge = NULLIF(TRIM(@monthly_charge), ''),
    total_charges = NULLIF(TRIM(@total_charges), ''),
    total_refunds = NULLIF(TRIM(@total_refunds), ''),
    total_extra_data_charges =
        NULLIF(TRIM(@total_extra_data_charges), ''),
    total_long_distance_charges =
        NULLIF(TRIM(@total_long_distance_charges), ''),
    total_revenue = NULLIF(TRIM(@total_revenue), '');

CREATE TABLE status (
    status_id VARCHAR(50),
    customer_id VARCHAR(50),
    record_count INT,
    quarter VARCHAR(10),
    satisfaction_score INT,
    customer_status VARCHAR(30),
    churn_label VARCHAR(10),
    churn_value INT,
    churn_score INT,
    cltv INT,
    churn_category VARCHAR(100),
    churn_reason VARCHAR(255)
);
LOAD DATA LOCAL INFILE "C:/Users/ADMIN/Desktop/ibm_telco_folder/Telco_customer_churn_status.csv"
INTO TABLE status
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    status_id,
    customer_id,
    @record_count,
    quarter,
    @satisfaction_score,
    customer_status,
    churn_label,
    @churn_value,
    @churn_score,
    @cltv,
    @churn_category,
    @churn_reason
)
SET
    record_count = NULLIF(TRIM(@record_count), ''),
    satisfaction_score = NULLIF(TRIM(@satisfaction_score), ''),
    churn_value = NULLIF(TRIM(@churn_value), ''),
    churn_score = NULLIF(TRIM(@churn_score), ''),
    cltv = NULLIF(TRIM(@cltv), ''),
    churn_category = NULLIF(TRIM(@churn_category), ''),
    churn_reason = NULLIF(TRIM(@churn_reason), '');





-- ============================================================
-- END
-- ============================================================
