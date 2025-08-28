create database google_ads_db;
use google_ads_db;

/*
create table ads_data(									# if we need a copy of the googe_ads data to want tables as raw and cleaned to distinguish 
ad_id VARCHAR(10),
campaign_name VARCHAR(100),
clicks INT,
impressions INT,
cost_num INT,
leads INT,
conversions INT,
conversion_rate INT,
sale_amount INT,
ad_date DATE,
location_clean VARCHAR(50),
device VARCHAR(20),
keyword VARCHAR(100)
);
*/

# Preview of 10 rows
SELECT * FROM google_ads LIMIT 10;

# Handle missing & inconsistent data 
SELECT * FROM google_ads WHERE ad_id IS NULL OR ad_id = '';										# we can find every null and " " values in specific column
SELECT * FROM google_ads WHERE  campaign_name IS NULL OR campaign_name = '';
SELECT * FROM google_ads WHERE  clicks IS NULL OR  clicks = '';
SELECT * FROM google_ads WHERE  impressions IS NULL OR  impressions = '';
SELECT * FROM google_ads WHERE  cost_num IS NULL OR  ost_num = '';
SELECT * FROM google_ads WHERE  leads IS NULL OR  leads = '';
SELECT * FROM google_ads WHERE conversions IS NULL OR  conversions = '';
SELECT * FROM google_ads WHERE  conversion_rate IS NULL OR  conversion_rate = '';
SELECT * FROM google_ads WHERE  sale_amount IS NULL OR  sale_amount = '';
SELECT * FROM google_ads WHERE ad_date  IS NULL OR   ad_date = '';
SELECT * FROM google_ads WHERE location_clean IS NULL OR   location_clean  = '';
SELECT * FROM google_ads WHERE device IS NULL OR  device = '';
SELECT * FROM google_ads WHERE keyword IS NULL OR  keyword = '';

# Standardising Data
# Text normalization
UPDATE google_ads					
SET campaign_name = 'data analytics course'							# changes to 'data analytics course' if it finds 'data' word in whole word in specificed column
WHERE campaign_name LIKE '%data%';

UPDATE google_ads
SET keyword = 'data analytics course'							
WHERE keyword LIKE '%data%';

# Remove extra spaces
UPDATE google_ads
SET keyword = TRIM(keyword);		# keyword is a coloum name it will trim the white spaces

# Handling Duplicates
# Checking for duplicates
SELECT ad_id, COUNT(*)
FROM google_ads
GROUP BY ad_id
HAVING COUNT(*) > 1;		# if count is more than 1, then we can flag as duplicate

# Removing duplicates if necessary
DELETE FROM google_ads		
WHERE rowid NOT IN (			# ROWID is often used for tasks like identifying and deleting duplicate rows, or in specific scenarios where direct physical access is required.
    SELECT MIN(rowid)
    FROM google_ads
    GROUP BY unique_column
);

# Checking if any Outliers & Numeric Issues exists
SELECT MIN(cost_num), MAX(cost_num), AVG(cost_num)				# by using aggregate function we can check the outliers
FROM google_ads;

# Applying Transformations for Consistency
# Converting text to lowercase
UPDATE google_ads SET location = LOWER(location_clean);			# sets coloumns to lower case 
UPDATE google_ads SET device= LOWER(device);


select count(*) from google_ads;			# gives total no.of records the database possess
DESCRIBE google_ads							# describes about types, null vales, keys etc..

