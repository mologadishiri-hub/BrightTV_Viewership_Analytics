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

The BrightTV Viewership Analytics project used a combination of data engineering, business intelligence and analytical reporting tools to transform raw viewing data into meaningful business insights.

| Technology | Purpose and Application |
|---|---|
| 🧱 **Databricks SQL** | Data ingestion, source-data exploration, data quality assessment, cleaning, transformation and preparation of analytical fact and dimension tables. |
| 🧱 **Databricks AI/BI Dashboards** | Development of interactive analytical dashboards, KPI reporting, viewer demographics, viewing behaviour and channel performance analysis. |
| 📊 **Power BI** | Star schema modelling, relationship management, DAX measures, interactive dashboards and audience performance analysis. |
| 📗 **Microsoft Excel** | PivotTables, PivotCharts, analytical summaries, KPI reporting and development of a public-facing executive dashboard. |
| 🐙 **GitHub** | Version control, project documentation, SQL script management and publication of approved portfolio deliverables. |
| 📊 **Looker Studio** |Interactive dashboard development and data visualisation. |
| 📗 **Google Sheets** | Prepared and organised aggregated datasets for Looker Studio reporting. |


### Technology Workflow

1. **Databricks SQL:** Prepared and transformed the source datasets into structured analytical tables.
2. **Power BI:** Developed the analytical data model, calculated measures and interactive reporting dashboards.
3. **Microsoft Excel:** Performed additional analysis using PivotTables and PivotCharts and developed an aggregated executive dashboard.
4. **GitHub:** Organised and published the project's technical documentation, analytical outputs and approved presentation materials.

Together, these technologies supported an end-to-end analytics workflow, from raw-data preparation to business reporting and portfolio presentation.

## 🔬 5. Project Methodology

The project followed an end-to-end data analytics methodology, covering the complete journey from business understanding and raw-data investigation to analytical modelling, business insights and executive reporting.

### 📋 5.1 Project Initiation & Business Understanding
- 🎯 Reviewed the business case and defined project objectives.
- 💡 Identified key business questions.
- 📅 Established project scope, deliverables and timeline.

### 🗄️ 5.2 Data Understanding & Ingestion
- 📂 Identified source datasets and relevant tables.
- ⚙️ Ingested datasets into Databricks.
- 🔍 Explored table structures, column names, data types and record counts.

### 🔎 5.3 Data Quality Assessment
- ⚠️ Investigated missing, blank and placeholder demographic values.
- 🔁 Examined duplicate records and repeated viewing sessions.
- 🆔 Compared viewer identifiers (`UserID0` and `userid4`).
- ⏱️ Investigated zero-duration and unusually long viewing sessions.
- ✅ Validated record counts, dimension key uniqueness and referential integrity.

### 🧹 5.4 Data Cleaning & Transformation

Data preparation and transformation were performed using Databricks SQL.

**👥 Viewer Profile Processing**
- Standardised gender values.
- Handled zero and missing age values.
- Created an age review flag.
- Cleaned province values.
- Retained other profile attributes.

**📺 Viewership Data Processing**
- Standardised channel names.
- Converted UTC timestamps to South African Standard Time (SAST).
- Extracted viewing dates and viewing hours.
- Converted viewing duration into seconds.
- Retained viewer identifiers for consistency validation.

### ⭐ 5.5 Data Modelling – Star Schema
- 🏗️ Prepared fact and dimension views.
- 🔗 Established one-to-many relationships.
- ✅ Validated dimension keys and referential integrity.

### 🧮 5.6 Power BI Analytical Modelling
- 📥 Imported prepared analytical tables.
- 🔗 Established model relationships.
- 📐 Developed DAX measures and calculated columns.
- 🎛️ Configured interactive slicers and filters.

### 📊 5.7 Databricks AI/BI Dashboard
Developed a four-page interactive dashboard covering:
- Executive Overview.
- Viewer Demographics.
- Viewing Behaviour & Consumption Patterns.
- Channel Performance.

The dashboard translates prepared analytical datasets into executive-level KPIs, audience insights and channel performance comparisons.
[📊 View BrightTV Databricks AI/BI Dashboard (PDF)](./Project%20Presentation/Databricks%20Dashboard/BrightTV_Viewership_Analytics_Dashboard_DB.pdf)

### 📊 5.8 Looker Studio Dashboard

Developed an interactive dashboard using aggregated analytical datasets to present:

- Executive-level viewing KPIs.
- Viewer demographic distribution.
- Viewing activity by day of week and hour.
- Weekday versus weekend viewing patterns.
- Channel performance comparisons.
- Average and median viewing duration by channel.

The dashboard provides an additional business intelligence reporting perspective, complementing the Power BI and Databricks AI/BI dashboards.

[📊 View BrightTV Looker Studio Dashboard (PDF)](./Project%20Presentation/Looker%20Studio%20Dashboard/BrightTV_Viewership_Analytics_LS_Dashboard.pdf)

### 💡 5.9 Business Analysis & Recommendations
- 🔍 Analysed audience demographics and viewing behaviour.
- 🏆 Evaluated channel performance.
- 📅 Identified viewing patterns and trends.
- 📣 Developed business recommendations.

### 🎤 5.10 Executive Presentation & Reporting
- 📑 Prepared project documentation and the Data Quality Report.
- 📊 Communicated key performance indicators and analytical findings.
- 💡 Presented business insights and recommendations.

### 🚀 5.11 Project Documentation & Portfolio Publishing
- 🗺️ Documented project architecture and data processing workflows.
- 💻 Organised SQL scripts and technical documentation.
- 📸 Published approved data model and dashboard screenshots.
- 🐙 Organised project deliverables on GitHub.

## 🔄 6. Data Preparation and Transformation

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

## ⭐ 7. Data Modelling

A star schema was developed with FACT_VIEWERSHIP at its centre, connected to three dimension tables:

- 👥 DIM_VIEWER
- 📺 DIM_CHANNEL
- 📅 DIM_DATE

The Power BI model uses one-to-many relationships and single-direction filtering.

## 📈 8. Executive Overview and Key Performance Indicators

| KPI | Result |
|---|---:|
| 📺 Total Viewing Sessions | 10,000 |
| 👥 Unique Viewers | 4,386 |
| ⏱️ Total Viewing Hours | 1,523 |
| 📊 Average Session Duration | 9.14 minutes |
| 📡 Total Channels | 19 |

## 📅 9. Viewing Trends and Patterns

- Friday recorded the highest viewing activity, with 1,675 sessions (16.75%).
- Monday recorded the lowest viewing activity, with 957 sessions (9.57%).
- March recorded the highest monthly viewing activity, with 4,816 sessions.
- April represents only one day of recorded activity and should not be compared with complete months.

## 👥 10. Viewer Demographics and Audience Insights

The largest recorded age group was 25–34, with 1,779 unique viewers.

The demographic analysis also identified missing and potentially unusual age values. These were considered when interpreting audience insights.

## 📡 11. Channel Performance

The three leading channels were:

| Channel | Viewing Sessions | Contribution |
|---|---:|---:|
| SuperSport Live Events | 1,662 | 16.62% |
| ICC Cricket World Cup 2011 | 1,465 | 14.65% |
| Channel O | 1,050 | 10.50% |

Together, these channels accounted for 41.77% of all recorded viewing sessions.

## 🔍 12. Data Quality and Validation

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

See the Project Documentation folder for the detailed Data Quality Report.

## 💡 13. Business Value and Recommendations

The findings can support BrightTV in:

- Improving audience engagement strategies.
- Understanding channel performance.
- Identifying viewing patterns.
- Supporting evidence-based programming decisions.
- Investigating unusual viewing durations and demographic data completeness.

## 📁 14. GitHub Repository Structure

The repository is organised into dedicated folders to provide a clear view of the project lifecycle, technical implementation and analytical deliverables.

| Folder | Contents |
|---|---|
| 📋 [Project Planning](./Project%20Planning/) | Gantt Chart and Miro data processing workflow. |
| 📄 [Project Documentation](./Project%20Documentation/) | Original case study, Data Quality Report and Project Methodology. |
| 💻 [Databricks SQL Scripts](./Databricks%20SQL%20Scripts/) | Data inspection, quality checks, transformations and final validation scripts. |
| 📊 [Project Presentation](./Project%20Presentation/) | Data model, Power BI dashboard screenshots and executive presentation. |
| 📈 [Excel Public Dashboard – View PDF](./Project%20Presentation/BrightTV_Executive_Dashboard_Public.pdf) | Excel dashboard exported as a PDF, presenting key viewership KPIs and audience insights. |

Explore the SQL scripts:

- [01 – Data Inspection](./Databricks%20SQL%20Scripts/01_Data_Inspection.sql)
- [02 – Data Quality Checks](./Databricks%20SQL%20Scripts/02_Data_Quality_Checks.sql)
- [03 – Data Transformation](./Databricks%20SQL%20Scripts/03_Data_Transformation.sql)
- [04 – Final Data Quality Validation](./Databricks%20SQL%20Scripts/04_Final_Data_Quality_Validation.sql)

### ⭐ Data Modelling

View the Power BI Star Schema:

![BrightTV Power BI Star Schema](./Project%20Presentation/Data%20Modelling/BrightTV_PowerBI_Star_Schema.png)

### 📊 Power BI Dashboards

Explore the four updated Power BI dashboard pages:

### 1. Executive Overview
![Executive Overview](./Project%20Presentation/Power%20BI_Dashboard/01_Executive%20Overview%20.png)

### 2. Viewing Trends
![Viewing Trends](./Project%20Presentation/Power%20BI_Dashboard/02_Viewing%20Trends.png)

### 3. Viewer Insights
![Viewer Insights](./Project%20Presentation/Power%20BI_Dashboard/03_Viewer%20Insights.png)

### 4. Audience & Channel Preferences
![Audience and Channel Preferences](./Project%20Presentation/Power%20BI_Dashboard/04_Audience%20%26%20Channel%20Preferences.png)

### 📊 Looker Studio Dashboard

- Developed an interactive dashboard using Google Sheets as the data source.
- Presented audience demographics, viewing trends, channel performance and viewing duration.
- [View BrightTV Looker Studio Dashboard (PDF)](./Project%20Presentation/Looker%20Studio%20Dashboard/BrightTV_Viewership_Analytics_LS_Dashboard.pdf)

### 🎤 Executive Presentation

- [View Executive Presentation (PDF)](./Project%20Presentation/BrightTV_Executive_Presentation.pdf)
- [View Executive Presentation (PowerPoint)](./Project%20Presentation/BrightTV_Viewership_Analytics_and_Audience_Insights.pptx)

- [View Public Executive Dashboard (PDF)](./Project%20Presentation/BrightTV_Executive_Dashboard_Public.pdf)


### 📑 Project Documentation

- [Original BrightTV Case Study](./Project%20Documentation/BrightTV_Case_Study.pdf)
- [Data Quality Report](./Project%20Documentation/BrightTV_Data_Quality_Report.pdf)
- [Project Methodology](./Project%20Documentation/BrightTV%20Project%20Methodology.pdf)

### 📅 Project Planning

- [Data Processing & Transformation Flowchart](./Project%20Planning/BrightTV_Data_Processing_Transformation_Flowchart.pdf)
- [Project Gantt Chart – Excel](./Project%20Planning/BrightTV_Project_Gantt_Chart.xlsx)

## 🏁 15. Project Conclusion

This project demonstrates an end-to-end data analytics workflow, from source-data inspection and SQL transformation to dimensional modelling, validation and Power BI reporting.

It highlights the importance of data quality, structured analytical modelling and translating data into meaningful business insights.

---

**📺 Project:** BrightTV Viewership Analytics  
**👩‍💻 Role:** Junior Data Analyst  
**🛠️ Technologies:** Databricks SQL | Power BI | GitHub
