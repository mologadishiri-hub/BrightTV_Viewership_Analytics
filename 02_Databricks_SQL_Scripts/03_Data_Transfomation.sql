-- =========================================================
-- 3.1 USER PROFILE CLEANING
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.user_profiles_raw

TARGET:
brighttv_analytics.cvm_insights.user_profiles_clean

TRANSFORMATION OPERATIONS:

1. GENDER CLEANING
   - Trimmed leading and trailing spaces.
   - Converted values to lowercase.
   - Converted NULL, 'none' and blank-space values to NULL.

2. AGE CLEANING
   - Converted age = 0 to NULL.
   - Retained other age values.

3. AGE REVIEW FLAG
   - Ages >= 100 flagged as 'Review'.
   - Other ages classified as 'Normal'.

4. PROVINCE CLEANING
   - Trimmed leading and trailing spaces.
   - Converted NULL, 'none' and blank-space values to NULL.
   - Retained other province values.

5. COLUMN STANDARDISATION
   - Gender renamed to gender_clean.
   - Age renamed to age_clean.
   - Province renamed to province_clean.
   - Social Media Handle renamed to social_media_handle.

6. RETAINED FIELDS
   - UserID, Name, Surname, Email and Race retained.

OUTPUT:
5,375 viewer profile records.

IMPORTANT:
Missing gender and province values were converted to NULL
at this stage. They were handled separately in downstream
analytical preparation.
*/

-- =========================================================
-- 3.2 VIEWERSHIP DATA CLEANING AND STANDARDISATION
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.viewership_raw

TARGET:
brighttv_analytics.cvm_insights.viewership_clean

OUTPUT:
10,000 viewing records.

TRANSFORMATION OPERATIONS:

1. SOURCE COLUMN SELECTION
   - UserID0
   - Channel2
   - RecordDate2
   - Duration 2
   - userid4

2. CHANNEL NAME STANDARDISATION
   - Applied LOWER() and TRIM().
   - Standardised channel naming conventions using CASE.
   - Unrecognised values assigned 'UNMAPPED'.

3. TIMESTAMP CONVERSION
   - Converted UTC timestamps to Africa/Johannesburg time.
   - Created viewing_timestamp_sast.

4. DATE EXTRACTION
   - Derived viewing_date_sast from the converted timestamp.

5. VIEWING HOUR EXTRACTION
   - Derived viewing_hour_sast from the converted timestamp.

6. DURATION CONVERSION
   - Converted original duration into seconds.
   - Created duration_seconds using HOUR(), MINUTE()
     and SECOND().

7. VIEWER IDENTIFIER RETENTION
   - Retained UserID0 and userid4 for comparison.
   - Both identifiers were available for subsequent
     data-quality investigation.

OUTPUT COLUMNS:
UserID0
Channel2
RecordDate2
duration_original
userid4
channel_name
viewing_timestamp_sast
viewing_date_sast
viewing_hour_sast
duration_seconds

IMPORTANT:
The original viewer identifiers were retained at this
stage. UserID0 was subsequently selected as the viewer
identifier in FACT_VIEWERSHIP.
*/

-- =========================================================
-- 3.3 VIEWER IDENTIFIER SELECTION AND FACT TABLE CREATION
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.viewership_clean

TARGET:
brighttv_analytics.cvm_insights.fact_viewership

TRANSFORMATION:

CREATE VIEW cvm_insights.fact_viewership AS

SELECT
    UserID0 AS UserID,
    channel_name,
    viewing_timestamp_sast,
    viewing_date_sast,
    viewing_hour_sast,
    duration_seconds

FROM brighttv_analytics.cvm_insights.viewership_clean;

VIEWER IDENTIFIER DECISION:

1. UserID0 was selected as the primary viewer identifier.
2. UserID0 was renamed to UserID.
3. userid4 was excluded from the fact table.
4. The identifier decision was supported by the
   preceding data-quality investigation.

FACT TABLE STRUCTURE:

- UserID
- channel_name
- viewing_timestamp_sast
- viewing_date_sast
- viewing_hour_sast
- duration_seconds

VALIDATION RESULTS:

Total viewing records: 10,000
Unique viewers: 4,386
Distinct channels: 19
Distinct viewing dates: 92

DATA MODELLING:
The fact table represents individual viewing records
and serves as the central table in the BrightTV
star-schema model.
*/

-- =========================================================
-- 3.4 DIMENSION TABLE PREPARATION
-- 3.4.1 VIEWER DIMENSION (DIM_VIEWER)
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.user_profiles_clean

TARGET:
brighttv_analytics.cvm_insights.dim_viewer

OBJECT TYPE:
VIEW

TRANSFORMATION:
Created a viewer dimension using CREATE VIEW.

Selected six fields from the cleaned user profile table:

1. UserID
2. gender_clean
3. Race
4. age_clean
5. age_review_flag
6. province_clean

No additional cleaning or calculations were applied
in this view. The existing transformations from
user_profiles_clean were retained.

OUTPUT:
5,375 viewer profiles.

PURPOSE:
Provides demographic attributes for viewer analysis
and connects viewer profiles to viewing activity
through UserID.
*/


-- =========================================================
-- 3.4.2 CHANNEL DIMENSION (DIM_CHANNEL)
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.FACT_VIEWERSHIP

TARGET:
brighttv_analytics.cvm_insights.dim_channel

OBJECT TYPE:
VIEW

TRANSFORMATION:
1. Selected channel_name from FACT_VIEWERSHIP.
2. Applied SELECT DISTINCT to retrieve unique channels.
3. Excluded records where channel_name IS NULL.

OUTPUT:
19 unique channels.

PURPOSE:
Provides a distinct list of channels for channel
performance analysis and connects to FACT_VIEWERSHIP
through channel_name.
*/

-- =========================================================
-- 3.4.3 DATE DIMENSION (DIM_DATE)
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.FACT_VIEWERSHIP

TARGET:
brighttv_analytics.cvm_insights.dim_date

OBJECT TYPE:
VIEW

TRANSFORMATION:

1. Selected distinct viewing dates from FACT_VIEWERSHIP.
2. Renamed viewing_date_sast to Date.
3. Extracted Year using YEAR().
4. Extracted Quarter using QUARTER().
5. Extracted Month_Number using MONTH().
6. Extracted Month_Name using DATE_FORMAT().
7. Extracted Day_Number using DAYOFWEEK().
8. Extracted Day_Name using DATE_FORMAT().
9. Excluded NULL viewing dates.

OUTPUT:
92 distinct calendar dates.

IMPORTANT:
The original DAYOFWEEK() numbering starts on Sunday:
Sunday = 1, Monday = 2, ..., Saturday = 7.

A separate Monday-based weekday number was later
created for weekly analysis in Power BI.
*/


-- =========================================================
-- 3.5 STAR SCHEMA AND DATA MODEL RELATIONSHIPS
-- =========================================================

/*
MODEL:
BrightTV Viewership Analytics Star Schema

CENTRAL FACT TABLE:
FACT_VIEWERSHIP

DIMENSION TABLES:

1. DIM_VIEWER
   Relationship:
   DIM_VIEWER[UserID] 1:* FACT_VIEWERSHIP[UserID]

2. DIM_CHANNEL
   Relationship:
   DIM_CHANNEL[channel_name] 1:*
   FACT_VIEWERSHIP[channel_name]

3. DIM_DATE
   Relationship:
   DIM_DATE[Date] 1:*
   FACT_VIEWERSHIP[viewing_date_sast]

RELATIONSHIP CONFIGURATION:
- One-to-many cardinality.
- Active relationships.
- Single-direction filtering.
- Dimension tables filter the fact table.

MEASURES:
Seven DAX measures created for analytical reporting.
A separate Measures table was used to organise measures.

PURPOSE:
The star schema supports analysis of viewing activity
across viewer demographics, channels and dates.
*/