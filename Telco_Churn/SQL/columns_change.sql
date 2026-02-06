SELECT * FROM telco_churn.demographics;

ALTER TABLE demographics 
RENAME COLUMN `Customer ID` TO customer_id,
RENAME COLUMN `Under 30` TO Under_30,
RENAME COLUMN `Senior Citizen` TO Senior_Citizen,
RENAME COLUMN `Number of Dependents` TO Number_of_Dependents;


ALTER TABLE location 
RENAME COLUMN `Customer ID` TO customer_id,
RENAME COLUMN `Zip Code` TO Zip_Code,
RENAME COLUMN `Lat Long` TO Lat_Long;


ALTER TABLE population 
RENAME COLUMN `Zip Code` TO Zip_Code;



ALTER TABLE services
  RENAME COLUMN `Customer ID` TO customer_id,
  RENAME COLUMN `Count` TO record_count,
  RENAME COLUMN `Quarter` TO fiscal_quarter,
  RENAME COLUMN `Referred a Friend` TO referral_flag,
  RENAME COLUMN `Number of Referrals` TO referral_count,
  RENAME COLUMN `Tenure in Months` TO tenure_months,
  RENAME COLUMN `Offer` TO offer_type,
  RENAME COLUMN `Phone Service` TO phone_service,
  RENAME COLUMN `Avg Monthly Long Distance Charges` TO avg_monthly_long_distance,
  RENAME COLUMN `Multiple Lines` TO multiple_lines,
  RENAME COLUMN `Internet Service` TO internet_service,
  RENAME COLUMN `Internet Type` TO internet_type,
  RENAME COLUMN `Avg Monthly GB Download` TO avg_monthly_gb_download,
  RENAME COLUMN `Online Security` TO online_security,
  RENAME COLUMN `Online Backup` TO online_backup,
  RENAME COLUMN `Device Protection Plan` TO device_protection,
  RENAME COLUMN `Premium Tech Support` TO tech_support,
  RENAME COLUMN `Streaming TV` TO streaming_tv,
  RENAME COLUMN `Streaming Movies` TO streaming_movies,
  RENAME COLUMN `Streaming Music` TO streaming_music,
  RENAME COLUMN `Unlimited Data` TO unlimited_data,
  RENAME COLUMN `Contract` TO contract_type,
  RENAME COLUMN `Paperless Billing` TO paperless_billing,
  RENAME COLUMN `Payment Method` TO payment_method,
  RENAME COLUMN `Monthly Charge` TO monthly_charge,
  RENAME COLUMN `Total Charges` TO total_charges,
  RENAME COLUMN `Total Refunds` TO total_refunds,
  RENAME COLUMN `Total Extra Data Charges` TO total_extra_data_charges,
  RENAME COLUMN `Total Long Distance Charges` TO total_long_distance_charges,
  RENAME COLUMN `Total Revenue` TO total_revenue;
  
  
  ALTER TABLE status
  RENAME COLUMN `Customer ID` TO customer_id,
  RENAME COLUMN `Count` TO record_count,
  RENAME COLUMN `Quarter` TO fiscal_quarter,
  RENAME COLUMN `Satisfaction Score` TO satisfaction_score,
  RENAME COLUMN `Customer Status` TO customer_status,
  RENAME COLUMN `Churn Label` TO churn_label,
  RENAME COLUMN `Churn Value` TO churn_value,
  RENAME COLUMN `Churn Score` TO churn_score,
  RENAME COLUMN `CLTV` TO cltv,
  RENAME COLUMN `Churn Category` TO churn_category,
  RENAME COLUMN `Churn Reason` TO churn_reason;

