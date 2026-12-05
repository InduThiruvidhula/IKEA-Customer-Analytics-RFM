# IKEA Customer Analytics: RFM Segmentation & Churn Analysis

## Business Problem
IKEA had two years of transaction data in separate sheets. The business wanted to know who its best customers were and how many customers it was losing.

## Project Workflow
1. *Data Preparation (SQL Server):* Combined the 2009-2010 and 2010-2011 data using UNION ALL. Dates and prices came in mixed formats, so I cleaned them using TRY_CONVERT and COALESCE, then ran validation queries to confirm that no dates or prices failed to convert.
2. *RFM Analysis (Python, Google Colab):* Applied Recency, Frequency and Monetary analysis in Google Colab to segment *5,881 customers* into 6 groups: Champions, Loyal, At Risk, Lost, New and Needs Attention.
3. *Dashboard (Power BI):* Built a 3-page dashboard:
   - Landing page
   - Business Overview (Revenue / Customer toggles)
   - RFM Analysis (Segment / Country toggles)

   Slicers for month, quarter, year, country, segment and churn status let stakeholders explore the data themselves.

## Key Insights
- *Champions* are only about *22%* of customers (1,291 of 5,881) but generate about *68%* of the *$17.4M* revenue.
- Overall *churn is 50.86%, and it peaked at **56.3% in 2010*.
- Retention is a big opportunity. *At Risk* customers are worth targeting with retention campaigns.

## Tools Used
- SQL Server
- Python (Google Colab)
- Power BI

## Repository Files
| File | Description |
|------|-------------|
| [retailclean.sql](retailclean.sql) | Data combining, cleaning and validation queries |
| [project.pbix](project.pbix) | 3-page interactive Power BI dashboard |

## What I Learned
This project helped me practice the full customer analytics workflow: data cleaning in SQL, RFM segmentation in Python, churn analysis and dashboard storytelling.
