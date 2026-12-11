/*
============================================================
PROJECT: BrightTV Viewership Analytics
SECTION: Data Inspection
FILE: 01_Data_Inspection.sql

DATABASE: brighttv_analytics
SCHEMA: cvm_insights
PLATFORM: Databricks SQL

PURPOSE:
Inspect the source, transformation and analytical
objects created during the BrightTV data analytics project.

============================================================
*/


-- =========================================================
-- STAGE 1: DATABASE AND SOURCE OBJECT INSPECTION
-- =========================================================

-- 1.1 List all tables and views in the project schema
SHOW TABLES IN brighttv_analytics.cvm_insights;


-- 1.2 Inspect the original user profile dataset
DESCRIBE TABLE
brighttv_analytics.cvm_insights.user_profiles_raw;


-- 1.3 Inspect the original viewership dataset
DESCRIBE TABLE
brighttv_analytics.cvm_insights.viewership_raw;


-- =========================================================
-- STAGE 2: CLEANED AND TRANSFORMATION OBJECT INSPECTION
-- =========================================================

-- 2.1 Inspect cleaned user profiles
DESCRIBE TABLE
brighttv_analytics.cvm_insights.user_profiles_clean;


-- 2.2 Inspect cleaned viewership records
DESCRIBE TABLE
brighttv_analytics.cvm_insights.viewership_clean;


-- 2.3 Inspect integrated demographics and viewership data
DESCRIBE TABLE
brighttv_analytics.cvm_insights.viewership_demographics_integrated;


-- 2.4 Inspect demographic identifier comparison
DESCRIBE TABLE
brighttv_analytics.cvm_insights.demographic_identifier_comparison;


-- 2.5 Inspect demographic records using UserID0
DESCRIBE TABLE
brighttv_analytics.cvm_insights.demographic_viewership_userid0;


-- 2.6 Inspect demographic records using UserID4
DESCRIBE TABLE
brighttv_analytics.cvm_insights.demographic_viewership_userid4;


-- =========================================================
-- STAGE 3: FINAL ANALYTICAL AND REPORTING OBJECT INSPECTION
-- =========================================================

-- 3.1 Inspect fact table
DESCRIBE TABLE
brighttv_analytics.cvm_insights.fact_viewership;


-- 3.2 Inspect viewer dimension
DESCRIBE TABLE
brighttv_analytics.cvm_insights.dim_viewer;


-- 3.3 Inspect channel dimension
DESCRIBE TABLE
brighttv_analytics.cvm_insights.dim_channel;


-- 3.4 Inspect date dimension
DESCRIBE TABLE
brighttv_analytics.cvm_insights.dim_date;

-- 3.5 Inspect channel monthly trends
DESCRIBE TABLE
brighttv_analytics.cvm_insights.channel_monthly_trends;


-- 3.6 Inspect channel performance
DESCRIBE TABLE
brighttv_analytics.cvm_insights.channel_performance;


-- 3.7 Inspect channel weekday and weekend analysis
DESCRIBE TABLE
brighttv_analytics.cvm_insights.channel_weekday_weekend;


-- 3.8 Inspect viewing time patterns
DESCRIBE TABLE
brighttv_analytics.cvm_insights.viewing_time_patterns;


-- 3.9 Inspect weekday and weekend viewing
DESCRIBE TABLE
brighttv_analytics.cvm_insights.weekday_weekend_viewing;


-- 3.10 Inspect date export view
DESCRIBE TABLE
brighttv_analytics.cvm_insights.dim_date_export;


-- 3.11 Inspect viewer export view
DESCRIBE TABLE
brighttv_analytics.cvm_insights.dim_viewer_export;

-- =========================================================
-- 3.12 RECORD-COUNT VALIDATION
-- Purpose: Verify the number of records in each
-- source, transformation and analytical object.
-- =========================================================

SELECT 'user_profiles_raw' AS Object_Name,
       COUNT(*) AS Total_Records
FROM brighttv_analytics.cvm_insights.user_profiles_raw
UNION ALL
SELECT 'viewership_raw', COUNT(*)
FROM brighttv_analytics.cvm_insights.viewership_raw
UNION ALL
SELECT 'user_profiles_clean', COUNT(*)
FROM brighttv_analytics.cvm_insights.user_profiles_clean
UNION ALL
SELECT 'viewership_clean', COUNT(*)
FROM brighttv_analytics.cvm_insights.viewership_clean
UNION ALL
SELECT 'viewership_demographics_integrated', COUNT(*)
FROM brighttv_analytics.cvm_insights.viewership_demographics_integrated
UNION ALL
SELECT 'demographic_identifier_comparison', COUNT(*)
FROM brighttv_analytics.cvm_insights.demographic_identifier_comparison
UNION ALL
SELECT 'demographic_viewership_userid0', COUNT(*)
FROM brighttv_analytics.cvm_insights.demographic_viewership_userid0
UNION ALL
SELECT 'demographic_viewership_userid4', COUNT(*)
FROM brighttv_analytics.cvm_insights.demographic_viewership_userid4
UNION ALL
SELECT 'channel_monthly_trends', COUNT(*)
FROM brighttv_analytics.cvm_insights.channel_monthly_trends
UNION ALL
SELECT 'channel_performance', COUNT(*)
FROM brighttv_analytics.cvm_insights.channel_performance
UNION ALL
SELECT 'channel_weekday_weekend', COUNT(*)
FROM brighttv_analytics.cvm_insights.channel_weekday_weekend
UNION ALL
SELECT 'viewing_time_patterns', COUNT(*)
FROM brighttv_analytics.cvm_insights.viewing_time_patterns
UNION ALL
SELECT 'weekday_weekend_viewing', COUNT(*)
FROM brighttv_analytics.cvm_insights.weekday_weekend_viewing
UNION ALL
SELECT 'dim_channel', COUNT(*)
FROM brighttv_analytics.cvm_insights.dim_channel
UNION ALL
SELECT 'dim_date', COUNT(*)
FROM brighttv_analytics.cvm_insights.dim_date
UNION ALL
SELECT 'dim_date_export', COUNT(*)
FROM brighttv_analytics.cvm_insights.dim_date_export
UNION ALL
SELECT 'dim_viewer', COUNT(*)
FROM brighttv_analytics.cvm_insights.dim_viewer
UNION ALL
SELECT 'dim_viewer_export', COUNT(*)
FROM brighttv_analytics.cvm_insights.dim_viewer_export
UNION ALL
SELECT 'fact_viewership', COUNT(*)
FROM brighttv_analytics.cvm_insights.fact_viewership
ORDER BY Object_Name;

-- =========================================================
-- 4. RECORD-COUNT VALIDATION: KEY OBSERVATIONS
-- =========================================================

/*
SOURCE DATA:
- user_profiles_raw: 5,375 records
- viewership_raw: 10,000 records

CLEANED DATA:
- user_profiles_clean: 5,375 records
- viewership_clean: 10,000 records

INTEGRATED DATA:
- viewership_demographics_integrated: 10,000 records

FINAL ANALYTICAL MODEL:
- fact_viewership: 10,000 records
- dim_viewer: 5,375 records
- dim_channel: 19 records
- dim_date: 92 records

EXPORT VIEWS:
- dim_viewer_export: 5,375 records
- dim_date_export: 92 records

REPORTING VIEWS:
- channel_monthly_trends: 56 records
- channel_performance: 19 records
- channel_weekday_weekend: 36 records
- viewing_time_patterns: 168 records
- weekday_weekend_viewing: 2 records

VALIDATION NOTE:
Source and cleaned datasets retain matching record counts.
The final fact table contains 10,000 viewing sessions.
Export views retain the record counts of their corresponding
dimension tables.
*/