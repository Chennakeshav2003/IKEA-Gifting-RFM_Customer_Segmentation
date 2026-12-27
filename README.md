# IKEA Gifting — E-commerce Customer Analytics & RFM Segmentation

An end-to-end **practice / tutorial recreation project** exploring customer behaviour and retention using **SQL Server, Python (Pandas), and Power BI**.

<p align="center">
<img src="Images/Home_Page.png" width="900">
</p>

> **Project context:** “IKEA Gifting” is a fictional business scenario used for this learning project. This repository is not affiliated with, endorsed by, or representative of IKEA.

## Project at a glance

The project follows a typical data analytics workflow: understand a business problem, prepare and clean raw transaction data, analyse customer purchasing behaviour, segment customers using RFM, and present the results in an interactive Power BI dashboard.

**Main learning objectives**
- Practise importing, exploring, cleaning, and validating transactional data in SQL Server.
- Use Python and Pandas to calculate customer-level metrics.
- Understand and implement Recency, Frequency, and Monetary (RFM) analysis.
- Translate analytical results into customer segments and business-friendly visuals.
- Build an interactive Power BI report.

## Dashboard preview

### Business Overview

<p align="center">
<img src="Images/Overview_Page.png" width="900">
</p>

This page presents a high-level view of customer and revenue performance, with filters for time, country, customer segment, and churn status.

### RFM Analysis

<p align="center">
<img src="Images/Analysis_Page.png" width="900">
</p>

This page focuses on customer segments, segment-level performance, RFM score summaries, and churn trends.

## What is RFM segmentation?

**RFM** is a customer analysis method that groups customers according to three dimensions of their purchasing history. It helps a business understand customer value and decide how to prioritise retention and marketing activity.

| Dimension | What it measures | Typical interpretation |
|---|---|---|
| **Recency (R)** | How recently a customer made a purchase | A more recent purchase generally indicates stronger current engagement. |
| **Frequency (F)** | How often a customer purchased during the analysis period | More purchases generally indicate repeat-purchase behaviour. |
| **Monetary (M)** | How much a customer spent during the analysis period | Higher spend indicates greater historical monetary contribution. |

### How the RFM scores work

1. Choose a **snapshot date** for the analysis.
2. Calculate one RFM row per customer:
   - **Recency:** days between the customer's most recent purchase and the snapshot date.
   - **Frequency:** number of distinct purchase invoices/orders (based on the project's transaction definition).
   - **Monetary:** total customer spend, usually calculated as `Quantity × Unit Price` for eligible sales rows.
3. Divide customers into score bands, commonly from **1 to 5** for each dimension.
4. Combine the three scores (for example, `R=5, F=5, M=5`) and apply segment rules.
5. Use the segments to guide possible business actions.

**Important scoring detail:** Recency is reverse-scored: a lower number of days since the last purchase should receive a higher Recency score. Frequency and Monetary are usually scored in the opposite direction: higher values receive higher scores. Exact quantile boundaries and segment rules depend on the implementation in the notebook.

### Customer segments used in this project

The report uses the following segment labels. These are rule-based groups created from RFM behaviour; they are not machine-learning predictions.

| Segment | General meaning | Example action a business could consider |
|---|---|---|
| **Champions** | Recent, frequent, and high-spending customers | Reward loyalty and encourage advocacy. |
| **Loyal** | Customers with strong repeat-purchase behaviour | Offer relevant cross-sell or loyalty benefits. |
| **New** | Customers with a recent purchase but limited purchase history | Welcome them and encourage a second purchase. |
| **At Risk** | Previously valuable or frequent customers who have not purchased recently | Consider a targeted win-back campaign. |
| **Needs Attention** | Customers showing mixed or weakening RFM signals | Test a personalised offer or engagement message. |
| **Lost** | Customers with long inactivity and weak recent engagement | Use low-cost reactivation tests; avoid assuming every customer can be recovered. |

### Churn definition used

For this exercise, a customer is flagged as churned/inactive when they have not purchased for **more than 90 days** relative to the selected analysis reference date. This is a simplified, rule-based inactivity definition for the project, not a statistically validated prediction that a customer will never return.

## Tools and technologies

| Tool | Role in the project |
|---|---|
| Microsoft SQL Server / SSMS | Data import, SQL exploration, transformation, cleaning, and validation |
| Python | Analysis and customer-level calculations |
| Pandas / NumPy | Data manipulation and numerical operations |
| Jupyter Notebook | Interactive Python development |
| Power BI Desktop | Interactive dashboard and visual reporting |
| DAX | Measures and calculations in Power BI |

## Dataset

The project uses the **Online Retail II** dataset from the UCI Machine Learning Repository.

- Dataset page: https://archive.ics.uci.edu/dataset/502/online+retail+ii
- The data contains anonymised online retail transactions from a UK-based non-store retailer.
- Download the original dataset directly from UCI rather than committing large raw CSV/Excel files to this repository.

Please review the dataset's licence and attribution requirements on the UCI page before redistributing any copy of the data.

## Project workflow

1. **Business understanding** — frame the customer value and retention questions.
2. **Data import and exploration (SQL)** — load the source transaction files and inspect columns, types, nulls, unusual values, and duplicates.
3. **Data cleaning (SQL)** — standardise dates and numeric fields, review invalid/cancelled transactions, handle missing customer identifiers, and validate row counts.
4. **RFM analysis (Python)** — calculate Recency, Frequency, and Monetary metrics per customer.
5. **Scoring and segmentation (Python)** — assign R/F/M scores and map customers to the segment categories.
6. **Dashboarding (Power BI)** — present overall performance, segment comparisons, and time-based trends.
7. **Validation** — compare totals and customer counts across SQL, Python, and Power BI before interpreting findings.

## Repository structure

```text
IKEA/
└── Dashboard/
    ├── dashboard as pdf.pdf
    └── power bi Dashboard.pbix
└── Data/
    ├── raw_dataset.zip
    └── cleaned_dataset.zip
└── Notebook/
    ├── python_notebook.ipynb
    └── SQL_query.sql
└── images/
    ├── home-page.png
    ├── business-overview.png
    ├── rfm-analysis.png
    └── ikea-logo.png
└── README.md
```

The structure above describes the key project artefacts. Your repository may contain additional files or use different folder names.

## How to reproduce the project

1. Install SQL Server Express and SQL Server Management Studio (SSMS).
2. Download Online Retail II from the UCI dataset page linked above.
3. Import the source data into SQL Server.
4. Open the SQL script in SSMS and review/update database, table, and file paths to match your local setup before executing it.
5. Export the cleaned transaction data in the format expected by the notebook.
6. Open the Jupyter notebook and update its input file path to your local exported file.
7. Run the notebook cells in order. Check the snapshot date, transaction definition, RFM scoring, and segment rules.
8. Open the Power BI report and update its data source path to your local output file, then refresh.
9. Validate that key totals and customer counts agree between the SQL output, Python results, and Power BI report.

**Reproducibility note:** Local file paths, SQL Server instance names, and data source settings are machine-specific and may need to be changed. Review the code and report connections before running.

## Learning outcomes

By completing this practice project, I practised:
- Connecting SQL-based data preparation with Python analysis.
- Cleaning and validating real-world transactional data.
- Aggregating transaction-level records into customer-level metrics.
- Understanding RFM scoring and rule-based customer segmentation.
- Communicating analytical results through an interactive Power BI dashboard.

## Tutorial acknowledgement

This is a **learning project recreated for practice** while following the end-to-end tutorial by **Mansi Goel**. Credit and thanks to Mansi Goel for the tutorial guidance and project walkthrough. The implementation and files in this repository are shared as my learning exercise; please refer to the original tutorial for the teaching material.

YouTube: https://www.youtube.com/@Mansi.goel.offical

## Disclaimer

This is an educational portfolio/practice project. “IKEA Gifting” is a fictional scenario and does not represent the real IKEA business. Any dashboard figures are derived from the public dataset and this project's processing choices; they are not real company results. The project should not be interpreted as an official IKEA analysis.

---

*Built for learning and practising SQL, Python, customer analytics, RFM segmentation, and Power BI.*
