# CampaignIQ | Marketing Campaign & A/B Testing Analysis

## Project Overview

CampaignIQ is an end-to-end data analytics project designed to evaluate marketing campaign effectiveness, measure customer conversion performance, and identify opportunities for campaign optimization using Python, SQL, and Power BI.

## Business Objectives

- Evaluate advertisement effectiveness against a control group.
- Measure conversion rates and relative conversion lift.
- Determine statistical significance through hypothesis testing.
- Analyze conversion performance across ad exposure segments.
- Identify patterns across peak ad exposure days and hours.
- Support data-driven marketing decisions.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn, SciPy
- **SQL:** MySQL, MySQL Workbench
- **Power BI:** Power Query, DAX, Interactive Dashboards
- **Google Colab:** Exploratory Data Analysis and Statistical Testing

## Dataset

Source: [Marketing A/B Testing Dataset - Kaggle](https://www.kaggle.com/datasets/faviovaz/marketing-ab-testing)

The dataset contains approximately 588,000 participants, including advertisement exposure, experimental group allocation, and conversion outcomes.

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Audience | 588K |
| Total Conversions | 15K |
| Overall Conversion Rate | 2.52% |
| Advertisement Conversion Rate | 2.55% |
| Control Group Conversion Rate | 1.79% |
| Relative Conversion Lift | 43.09% |

## Project Workflow

### 1. Python - Data Analysis

- Data cleaning and preprocessing
- Exploratory data analysis
- Conversion rate analysis
- Chi-square hypothesis testing
- Confidence interval estimation
- Relative and absolute conversion lift calculation

### 2. SQL - Business Analysis

- Data aggregation and segmentation
- Campaign performance comparison
- Day-wise and hour-wise conversion analysis
- Common Table Expressions (CTEs)
- Window functions and ranking
- Ad exposure segment analysis

### 3. Power BI - Data Visualization

- Interactive marketing analytics dashboard
- DAX-based KPI calculations
- Campaign performance comparison
- Audience distribution analysis
- Exposure segmentation
- Dynamic slicers and conditional formatting

The dashboard uses CSV imports, while MySQL is used separately for analytical queries.

## Key Findings

- The advertisement group achieved a higher conversion rate than the control group.
- The campaign demonstrated a relative conversion lift of 43.09%.
- Hypothesis testing indicated a statistically significant difference between the experimental groups.
- High ad exposure was associated with stronger conversion performance.
- Low exposure segments showed weaker relative performance.

## Business Recommendations

- Prioritize campaign strategies supported by experimental evidence.
- Conduct further controlled experiments to optimize advertisement frequency.
- Investigate underperforming exposure segments.
- Monitor conversion performance across audience segments.
- Evaluate campaign costs before making budget allocation decisions.

Exposure segment findings are observational and do not independently establish causation.

## Dashboard

[View Power BI Dashboard Report (PDF)](campainq.pdf)

[Download Power BI Dashboard](campainq.pbix)

## Project Files

| File | Description |
|---|---|
| Python Notebook | Data cleaning, EDA and statistical analysis |
| Marketing_SQL_Analysis.sql | SQL business analysis |
| marketing_AB.csv | Original dataset |
| campainq.pbix | Interactive Power BI dashboard |
| campainq.pdf | Dashboard report |

## Author

**Mrunmayee Bodade**

Electronics and Telecommunication Engineering Graduate | Aspiring Data Analyst

## Conclusion

CampaignIQ demonstrates the integration of data preprocessing, SQL analysis, statistical hypothesis testing, business intelligence, and actionable insights to support marketing decision-making.
