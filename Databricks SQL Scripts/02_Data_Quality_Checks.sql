/*
============================================================
PROJECT: BrightTV Viewership Analytics
FILE: 02_Data_Quality_Checks.sql
SECTION: 1 - NULL AND MISSING VALUE CHECKS

PURPOSE:
Identify NULL values in source and cleaned datasets.
============================================================
*/

USE CATALOG brighttv_analytics;
USE SCHEMA cvm_insights;


-- =========================================================
-- 1.1 CHECK NULL VALUES IN USER PROFILES RAW
-- =========================================================

SELECT
    COUNT(*) AS Total_Records,
    COUNT(*) - COUNT(UserID) AS Missing_UserID,
    COUNT(*) - COUNT(gender) AS Missing_Gender,
    COUNT(*) - COUNT(age) AS Missing_Age,
    COUNT(*) - COUNT(province) AS Missing_Province
FROM user_profiles_raw;

-- =========================================================
-- 1.2 FINDINGS: RAW USER PROFILE NULL CHECK
-- =========================================================

/*
RESULTS:
Total records inspected: 5,375

NULL values identified:
UserID                : 0
Name                  : 0
Surname               : 0
Email                 : 0
Gender                : 0
Race                  : 0
Age                   : 0
Province               : 0
Social Media Handle   : 0

OBSERVATION:
No SQL NULL values were identified in the nine
inspected columns of user_profiles_raw.

NOTE:
Further checks are required to identify empty strings,
placeholder values and invalid demographic entries.
*/

-- =========================================================
-- 1.4 FINDINGS: RAW VIEWERSHIP NULL CHECK
-- =========================================================

/*
RESULTS:
Total records inspected: 10,000

NULL values identified:
UserID0       : 0
Channel2      : 0
RecordDate2   : 0
Duration 2    : 0
userid4       : 0

OBSERVATION:
No SQL NULL values were identified in the five
inspected columns of viewership_raw.

NOTE:
Further checks are required for empty strings,
invalid values and identifier consistency.
*/

-- =========================================================
-- 1.5 FINDINGS: CLEANED USER PROFILE NULL CHECK
-- =========================================================

/*
RESULTS:
Total records inspected: 5,375

Missing UserID: 0
Missing Gender: 920
Missing Age: 920
Missing Province: 920

Ages flagged for review: 8

OBSERVATIONS:
1. All 5,375 user records were retained.
2. Missing demographic information was standardised
   during the cleaning process.
3. No missing UserIDs were identified.
4. Eight age records were flagged for further review.

DATA QUALITY NOTE:
Missing demographic values were retained as NULL
rather than replaced with assumed information.
*/

-- =========================================================
-- 1.7 FINDINGS: CLEANED VIEWERSHIP NULL CHECK
-- =========================================================

/*
RESULTS:
Total records inspected: 10,000

NULL values identified:
UserID0                  : 0
Channel2                 : 0
RecordDate2              : 0
duration_original        : 0
userid4                  : 0
channel_name             : 0
viewing_timestamp_sast   : 0
viewing_date_sast        : 0
viewing_hour_sast        : 0
duration_seconds         : 0

OBSERVATIONS:
1. All 10,000 viewing records were retained.
2. No SQL NULL values were identified in the
   inspected original and transformed columns.
3. All records contain populated SAST date and
   timestamp fields.
4. All records contain populated duration_seconds.

DATA QUALITY NOTE:
Additional validation is required to identify
invalid values, empty strings and duration anomalies.
*/

-- =========================================================
-- 2.1 FINDINGS: EMPTY STRINGS IN RAW USER PROFILES
-- =========================================================

/*
Total records inspected: 5,375

Blank values identified:
Name                  : 0
Surname               : 0
Email                 : 0
Gender                : 218
Race                  : 231
Province              : 218
Social Media Handle   : 0

OBSERVATION:
Empty strings were identified in three demographic
columns: Gender, Race and Province.

These values were not detected by the initial
SQL NULL checks.

CONCLUSION:
Empty strings must be investigated separately
from SQL NULL values during data-quality assessment.
*/


-- =========================================================
-- 2.2 FINDINGS: PLACEHOLDER VALUES IN RAW USER PROFILES
-- =========================================================

/*
Total records inspected: 5,375

Placeholder values ('none') identified:

Gender: 702
Province: 702
Race: 1,078

OBSERVATION:
The raw dataset contained text placeholders representing
missing demographic information.

These values were not detected by SQL NULL checks.

CLEANING IMPLICATION:
Placeholder values were standardised during the
user profile cleaning process.

NOTE:
Counts across columns must not be added to calculate
unique affected users because missing values may overlap.
*/

-- =========================================================
-- 2.3 FINDINGS: RACE COLUMN VALUE DISTRIBUTION
-- =========================================================

/*
Total records inspected: 5,375

Race value distribution:

black          : 1,811
None           : 1,078
indian_asian   : 768
white           : 760
coloured        : 679
Blank           : 231
other           : 48

OBSERVATIONS:
1. The Race column contains 1,078 text placeholders
   represented as 'None'.
2. An additional 231 records contain blank values.
3. These values were not converted into SQL NULLs
   during the original cleaning process.
4. The Race column therefore requires further
   standardisation before demographic analysis.

DATA QUALITY FINDING:
Missing Race information remains represented by
text placeholders and blank values.
*/

-- =========================================================
-- 2.4 FINDINGS: RAW VIEWERSHIP CHANNEL VALIDATION
-- =========================================================

/*
Total records inspected: 10,000

Blank channel names: 0
Placeholder channel names: 0

OBSERVATION:
No blank or recognised placeholder channel values
were identified in the raw viewership dataset.

NOTE:
Further checks may be required for inconsistent
channel naming and duplicate representations.
*/

-- =========================================================
-- 2.5 FINDINGS: CLEANED VIEWERSHIP CHANNEL VALIDATION
-- =========================================================

/*
Total records inspected: 10,000

Blank channel names: 0
Placeholder channel names: 0

OBSERVATION:
No blank or recognised placeholder values were
identified in the transformed channel_name column.

CONCLUSION:
Channel values remained populated after transformation.
*/

-- =========================================================
-- 3.1 FINDINGS: DUPLICATE USERID VALIDATION
-- =========================================================

/*
Total records: 5,375
Unique UserIDs: 5,375
Duplicate UserIDs: 0

OBSERVATION:
All user profile records contain unique UserIDs.

CONCLUSION:
No duplicate user identifiers were detected.
UserID provides a unique key for the viewer dimension.
*/

-- =========================================================
-- 3.2 FINDINGS: SOURCE-LEVEL DUPLICATE INVESTIGATION
-- =========================================================

/*
INVESTIGATION:
Repeated viewer, channel and timestamp combinations
were identified in the raw viewership dataset.

RESULTS:
Repeated combinations in raw data: 7
Repeated combinations in fact table: 7

Further investigation of the fact table identified:
- 6 pairs identical across six inspected fields.
- 1 pair with different duration values.

OBSERVATION:
The seven repeated combinations were already present
in the original source data and were carried through
the transformation process.

CONCLUSION:
No evidence from this investigation indicates that
these repeated combinations were introduced by the
transformation process.

RECOMMENDATION:
Retain the original records until their business
meaning and source-system behaviour are confirmed.
Do not automatically remove them.
*/


-- =========================================================
-- 3.1 FINDINGS: USERID CONSISTENCY VALIDATION
-- =========================================================

/*
Total records: 10,000

Matching UserIDs: 9,515 (95.15%)
Mismatched UserIDs: 485 (4.85%)

Missing UserID0: 0
Missing userid4: 0

OBSERVATION:
Two viewer identifier columns were compared.
485 records contained different identifier values.

DATA QUALITY IMPLICATION:
Identifier inconsistencies may affect the accuracy
of relationships between viewership records and
viewer demographic profiles.

RECOMMENDATION:
Investigate mismatched identifiers before using
them for viewer-level analysis.
*/

-- =========================================================
-- 3.3 FINDINGS: FACT TABLE USER IDENTIFIER VALIDATION
-- =========================================================

/*
FACT_VIEWERSHIP:
Total records: 10,000
Unique viewers: 4,386

IDENTIFIER COMPARISON:

viewership_clean UserID0: 4,386
viewership_clean userid4: 4,080
FACT_VIEWERSHIP UserID: 4,386

OBSERVATION:
The unique viewer count in FACT_VIEWERSHIP matches
the distinct UserID0 count in viewership_clean.

FINDING:
This supports the use of UserID0 as the viewer
identifier in the analytical fact table.

VALIDATION REQUIRED:
Inspect the transformation SQL to confirm the
exact source-to-target identifier mapping.
*/


-- =========================================================
-- 3.4 FINDINGS: FACT TABLE IDENTIFIER SOURCE
-- =========================================================

/*
TRANSFORMATION VALIDATION:

FACT_VIEWERSHIP was created using:

UserID0 AS UserID

FINDINGS:
1. UserID0 was selected as the primary viewer identifier.
2. The source column was renamed to UserID.
3. userid4 was not selected for the fact table.
4. FACT_VIEWERSHIP contains 4,386 unique viewers.

DATA QUALITY CONSIDERATION:
485 source records contain mismatches between
UserID0 and userid4.

Both identifiers matched existing viewer profiles.
The selection of UserID0 should therefore be documented
as an analytical modelling decision.

RECOMMENDATION:
Retain the original identifier mapping and flag
the 485 mismatches for further investigation.
*/


-- =========================================================
-- 3.5 FACT_VIEWERSHIP TRANSFORMATION DOCUMENTATION
-- =========================================================

/*
SOURCE:
brighttv_analytics.cvm_insights.viewership_clean

TARGET:
brighttv_analytics.cvm_insights.fact_viewership

TRANSFORMATIONS:

UserID0                  -> UserID
channel_name             -> channel_name
viewing_timestamp_sast   -> viewing_timestamp_sast
viewing_date_sast        -> viewing_date_sast
viewing_hour_sast        -> viewing_hour_sast
duration_seconds         -> duration_seconds

OBSERVATIONS:
1. UserID0 was selected as the primary viewer identifier.
2. UserID0 was renamed to UserID.
3. userid4 was excluded from the fact table.
4. All six analytical columns were selected directly
   from viewership_clean.
5. No JOIN or aggregation was performed in this view.

DATA QUALITY CONSIDERATION:
485 source records contain mismatches between UserID0
and userid4. These remain flagged for investigation.
*/

-- =========================================================
-- 4.1 FINDINGS: VIEWING DURATION VALIDATION
-- =========================================================

/*
Total viewing sessions: 10,000

Zero-duration sessions: 860 (8.6%)
Negative-duration sessions: 0

Minimum duration: 0 seconds
Maximum duration: 41,368 seconds

OBSERVATIONS:
1. 860 sessions have a recorded duration of zero.
2. No negative duration values were identified.
3. The longest recorded session is approximately
   11.49 hours.

DATA QUALITY CONSIDERATION:
Zero-duration sessions require further investigation
before deciding whether they should be excluded.

No records have been removed.
*/


-- =========================================================
-- 4.2 FINDINGS: ZERO-DURATION SESSIONS BY CHANNEL
-- =========================================================

/*
Total zero-duration sessions: 860

Highest contributing channels:

SuperSport Live Events       : 196
ICC Cricket World Cup 2011   : 107
SuperSport Blitz             : 105
Cartoon Network              : 82
Trace TV                     : 62
Boomerang                    : 61
Africa Magic                 : 57
CNN                          : 54
Channel O                    : 54

OBSERVATION:
The three leading channels account for 408
zero-duration sessions (47.44%).

DATA QUALITY CONSIDERATION:
Zero-duration sessions are concentrated in certain
channels and require further investigation.

No records have been removed.
*/


-- =========================================================
-- 4.3 FINDINGS: LONG VIEWING SESSION VALIDATION
-- =========================================================

/*
Sessions exceeding one hour: 330 (3.3%)

Minimum duration in this group: 3,602 seconds
Maximum duration: 41,368 seconds (approximately 11.49 hours)

OBSERVATION:
330 viewing sessions exceeded one hour.

DATA QUALITY CONSIDERATION:
Unusually long sessions may require investigation
to establish whether they represent genuine viewing
activity or incomplete session recording.

No records have been removed.
*/


-- =========================================================
-- 4.4 FINDINGS: VIEWING TIMESTAMP AND DATE RANGE
-- =========================================================

/*
Earliest viewing: 2016-01-01 02:32:00 SAST
Latest viewing:   2016-04-01 01:37:00 SAST

Distinct viewing dates: 92

REPORTING PERIOD:
1 January 2016 - 1 April 2016 (SAST)

OBSERVATIONS:
1. The dataset covers 92 distinct viewing dates.
2. February includes 29 days (leap year).
3. April contains only one day of viewing data.

REPORTING CONSIDERATION:
April should not be compared directly with the
complete months of January, February and March.
*/

-- =========================================================
-- 5.2 DATA QUALITY ASSESSMENT: FINAL SUMMARY
-- =========================================================

/*
PROJECT: BRIGHTTV VIEWERSHIP ANALYTICS
DATABASE: brighttv_analytics
SCHEMA: cvm_insights

DATA QUALITY INVESTIGATIONS COMPLETED:

1. SQL NULL VALUE CHECKS
2. EMPTY STRING AND PLACEHOLDER CHECKS
3. RAW AND CLEANED DATA COMPARISONS
4. DEMOGRAPHIC DATA QUALITY INVESTIGATION
5. CHANNEL VALUE VALIDATION
6. DUPLICATE USER IDENTIFIER CHECKS
7. POTENTIAL DUPLICATE VIEWING SESSION INVESTIGATION
8. USERID CONSISTENCY VALIDATION
9. VIEWING DURATION VALIDATION
10. TIMESTAMP AND DATE RANGE VALIDATION

KEY FINDINGS:

- 5,375 user profiles inspected.
- 10,000 viewing sessions inspected.
- 485 mismatched viewer identifiers identified.
- 7 repeated viewer/channel/timestamp combinations
  identified in both raw and fact data.
- 860 zero-duration sessions identified.
- 330 sessions exceeded one hour.
- 92 distinct viewing dates identified.
- Reporting period: 1 January - 1 April 2016 (SAST).

DATA QUALITY RECOMMENDATIONS:

- Investigate the 485 mismatched identifiers.
- Review the six exact duplicate pairs and one
  different-duration pair.
- Investigate zero-duration sessions.
- Review unusually long viewing sessions.
- Standardise missing Race values before any
  future Race-based demographic analysis.

IMPORTANT:
No records were deleted during these investigations.
Findings and unresolved issues have been documented
for transparent reporting.
*/