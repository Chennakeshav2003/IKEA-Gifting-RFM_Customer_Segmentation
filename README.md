# IKEA Gifting — Customer Analytics & RFM Segmentation

> **Tutorial-guided learning project** using SQL Server, Python (pandas), and Power BI.  
> This repository is a recreation/learning exercise based on Mansi Goel's end-to-end analytics tutorial. It is not an original project design.

## Repository description (GitHub)

**Suggested description:**  
`Tutorial-guided e-commerce customer analytics project using SQL Server, Python (Pandas), RFM segmentation, and Power BI.`

**Suggested topics:**  
`sql-server` `python` `pandas` `power-bi` `rfm-analysis` `customer-segmentation` `customer-analytics` `data-cleaning` `jupyter-notebook` `portfolio-project`

## Project overview

This project follows an end-to-end analytics workflow for a fictional gifting/e-commerce business scenario:

1. Define the business problem and analysis questions.
2. Import, combine, inspect, and clean Online Retail II transactions in SQL Server.
3. Calculate customer Recency, Frequency, and Monetary value in Python.
4. Score and group customers into RFM segments and apply a 90-day inactivity flag.
5. Present customer and revenue trends in a multi-page Power BI report.

The business name and tutorial framing are part of the learning resource. This project is not affiliated with or endorsed by IKEA.

## Tools

- Microsoft SQL Server Express
- SQL Server Management Studio (SSMS)
- Python 3
- pandas and NumPy
- Jupyter Notebook
- Power BI Desktop
- DAX

## Dataset

**Online Retail II** from the UCI Machine Learning Repository:  
https://archive.ics.uci.edu/dataset/502/online+retail+ii

The source contains anonymized transaction records from a UK-based online retailer. The dataset is licensed CC BY 4.0 according to UCI. See [`data/README.md`](data/README.md) for download, local folder, and export instructions.

Raw datasets and generated Excel extracts are not committed because they are large and reproducible from the official source.

## Repository structure

```text
.
├── sql/
│   └── 01_import_combine_clean_retail.sql
├── python/
│   └── 01_rfm_segmentation_tutorial_recreation.ipynb
├── powerbi/
│   └── README.md
├── data/
│   └── README.md
├── docs/
│   └── CREDITS_AND_ATTRIBUTION.md
├── assets/
│   └── (add your own approved screenshots here)
├── requirements.txt
├── .gitignore
└── README.md
```

## How to reproduce

### 1. Get the dataset

Download Online Retail II from UCI and export its two worksheets to CSV files. Follow [`data/README.md`](data/README.md).

### 2. Run SQL

1. Install SQL Server Express and SSMS.
2. Connect to your local SQL Server instance.
3. Import both CSV files into the project database. Use the source table names expected in the SQL script, or update the script to match your import.
4. Open and run [`sql/01_import_combine_clean_retail.sql`](sql/01_import_combine_clean_retail.sql) in order.
5. Review row counts, failed conversions, missing values, invalid quantities, and duplicate handling.
6. Export `dbo.RetailCleaned` as `RetailCleaned.csv`.

**Important:** The SQL script assumes the imported tables are named `dbo.[Year 2009 - 2010]` and `dbo.[Year 2010-2011]`, and that the customer field is named `Customer_ID`. Adjust these names if your import wizard creates different names.

### 3. Run Python

1. Install Anaconda or Python with Jupyter.
2. Install packages with `pip install -r requirements.txt`.
3. Put the exported `RetailCleaned.csv` in the notebook's working directory.
4. Run the notebook cells from top to bottom.

The supplied notebook reads the CSV with `header=None` and assigns column names itself. Export without headers to match that expectation. If you export with headers, update the notebook's `read_csv` call and column handling first.

The notebook calculates RFM metrics, quintile scores, customer segments, a 90-day inactivity flag, and exports `EcommerceDashboardData.xlsx`.

### 4. Open the Power BI report

The `.pbix` and `.pbit` are not included in this public-ready starter repository. Review `powerbi/README.md` before adding a report. If you add your own approved report, update its source path to your local `EcommerceDashboardData.xlsx` and refresh.

## RFM definitions

- **Recency:** number of days since the customer's most recent purchase at the chosen snapshot date.
- **Frequency:** number of distinct invoices/orders for the customer.
- **Monetary:** total transaction value calculated as quantity multiplied by unit price.
- **Churn flag:** customers with Recency greater than 90 days are flagged as churned/inactive for this analysis. This is a project rule, not a predictive churn model.

Segments in the notebook: Champions, Loyal, At Risk, New, Needs Attention, and Lost.

## Validation before publishing findings

Do not copy numerical findings from the tutorial README without checking your own output. The supplied dashboard PDF appears to show 5,881 customers and approximately $17.4M revenue, but its segment table shows 22 Champions and 2,685 Loyal customers. The tutorial README states a different Champions share and revenue contribution. Reconcile the segment counts, scoring logic, and dashboard measures before publishing percentages or conclusions.

Add your own validated findings here after reconciliation:

- Total customers: [validated value]
- Total revenue: [validated value and currency]
- Churn/inactivity rate: [validated value]
- Most valuable segment: [validated result]
- One additional insight: [validated result]

## Screenshots

Add screenshots that you created and have permission to publish to `assets/`, then embed them here, for example:

```markdown
![Business overview dashboard](assets/business-overview.png)
```

Avoid uploading screenshots containing private paths, account information, or assets you do not have permission to redistribute.

## Credits and disclaimer

See [`docs/CREDITS_AND_ATTRIBUTION.md`](docs/CREDITS_AND_ATTRIBUTION.md). This is a tutorial-guided recreation; credit the original tutorial creator and the UCI dataset. Do not imply affiliation with IKEA or claim the tutorial's original design/work as your own.

## License

No license is applied to this repository yet. Because this is a tutorial-derived project containing third-party material, do not add an MIT or other open-source license until you have confirmed you have the rights to license every included component.
