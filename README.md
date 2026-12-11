# 📺 BrightTV Viewership Analytics

### Understanding Audience Behaviour, Channel Performance and Viewing Trends

---

## 📌 1. Project Overview

This project presents an end-to-end viewership analytics case study developed for BrightTV, a fictional television broadcasting company.

The objective was to analyse viewer behaviour, understand channel performance, identify viewing patterns and generate insights to support audience engagement and business decision-making.

Using Databricks SQL for data preparation and transformation, and Power BI for data modelling, analysis and visualisation, the project transforms raw viewing records into structured analytical datasets and business insights.

## 🎯 2. Business Objectives

| Icon | Objective | Description |
|---|---|---|
| 📈 | Viewing Trends | Analyse viewing activity across days, weeks and months. |
| 📺 | Channel Performance | Identify channels attracting the highest viewing activity. |
| 👥 | Audience Insights | Examine viewer demographics and channel preferences. |
| 🎯 | Business Opportunities | Identify opportunities to improve audience engagement. |

## 📊 3. Dataset Overview

The final analytical model contains four primary tables:

| Table | Description | Records |
|---|---|---:|
| FACT_VIEWERSHIP | Individual viewing sessions | 10,000 |
| DIM_VIEWER | Viewer demographic profiles | 5,375 |
| DIM_CHANNEL | Unique television channels | 19 |
| DIM_DATE | Viewing date dimension | 92 |

**Analysis period:** 1 January 2016 – 1 April 2016 (SAST).

The final date includes five viewing sessions following the conversion of UTC timestamps to South African Standard Time.

## 🛠️ 4. Tools and Technologies

- 🧱 **Databricks SQL** – Data processing, SQL queries and transformation.
- 📊 **Power BI** – Data modelling, DAX measures and visualisation.
- 🐙 **GitHub** – Version control and project documentation.

## 🔄 5. Data Preparation and Transformation

The preparation process included:

1. Source-data inspection.
2. Missing-value and consistency checks.
3. Standardisation of channel names.
4. Viewer identifier validation.
5. Conversion of UTC timestamps to South African Standard Time.
6. Extraction of viewing dates and hours.
7. Conversion of viewing durations into seconds.
8. Preparation of fact and dimension tables.
9. Final data-quality validation.

## ⭐ 6. Data Modelling

A star schema was developed with FACT_VIEWERSHIP at its centre, connected to three dimension tables:

- 👥 DIM_VIEWER
- 📺 DIM_CHANNEL
- 📅 DIM_DATE

The Power BI model uses one-to-many relationships and single-direction filtering.

## 📈 7. Executive Overview and Key Performance Indicators

| KPI | Result |
|---|---:|
| 📺 Total Viewing Sessions | 10,000 |
| 👥 Unique Viewers | 4,386 |
| ⏱️ Total Viewing Hours | 1,523 |
| 📊 Average Session Duration | 9.14 minutes |
| 📡 Total Channels | 19 |

## 📅 8. Viewing Trends and Patterns

- Friday recorded the highest viewing activity, with 1,675 sessions (16.75%).
- Monday recorded the lowest viewing activity, with 957 sessions (9.57%).
- March recorded the highest monthly viewing activity, with 4,816 sessions.
- April represents only one day of recorded activity and should not be compared with complete months.

## 👥 9. Viewer Demographics and Audience Insights

The largest recorded age group was 25–34, with 1,779 unique viewers.

The demographic analysis also identified missing and potentially unusual age values. These were considered when interpreting audience insights.

## 📡 10. Channel Performance

The three leading channels were:

| Channel | Viewing Sessions | Contribution |
|---|---:|---:|
| SuperSport Live Events | 1,662 | 16.62% |
| ICC Cricket World Cup 2011 | 1,465 | 14.65% |
| Channel O | 1,050 | 10.50% |

Together, these channels accounted for 41.77% of all recorded viewing sessions.

## 🔍 11. Data Quality and Validation

Final validation confirmed:

- Expected record counts across all four analytical tables.
- No duplicate keys in the three dimension tables.
- No unmatched viewing records against the viewer, channel and date dimensions.
- No missing essential analytical keys in the fact table.
- No negative viewing durations.

Additional observations:

- 860 sessions (8.6%) had zero viewing duration.
- The longest recorded viewing session was 41,368 seconds, approximately 11.49 hours.
- Missing demographic information was retained and handled separately for reporting.

These observations were documented rather than removed from the original records.

See the `01_Project_Documentation` folder for the detailed Data Quality Report.

## 💡 12. Business Value and Recommendations

The findings can support BrightTV in:

- Improving audience engagement strategies.
- Understanding channel performance.
- Identifying viewing patterns.
- Supporting evidence-based programming decisions.
- Investigating unusual viewing durations and demographic data completeness.

## 🏁 13. Project Conclusion

This project demonstrates an end-to-end data analytics workflow, from source-data inspection and SQL transformation to dimensional modelling, validation and Power BI reporting.

It highlights the importance of data quality, structured analytical modelling and translating data into meaningful business insights.

---

**📺 Project:** BrightTV Viewership Analytics  
**👩‍💻 Role:** Junior Data Analyst  
**🛠️ Technologies:** Databricks SQL | Power BI | SQL | GitHub
