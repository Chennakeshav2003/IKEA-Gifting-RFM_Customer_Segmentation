# Dataset instructions

The raw Online Retail II files are intentionally not committed to this repository.
Download the official dataset from the UCI Machine Learning Repository:

https://archive.ics.uci.edu/dataset/502/online+retail+ii

Dataset: **Online Retail II** (two worksheets / periods). Please read and follow the
dataset's CC BY 4.0 attribution terms.

## Local files expected

Place your two CSV exports in a local `data/raw/` folder (create it on your computer):

- `online_retail_II_page_1.csv`
- `online_retail_II_page_2.csv`

Import them into SQL Server using the table names referenced in
`sql/01_import_combine_clean_retail.sql`, or update the SQL script to match the
names you choose.

After cleaning, export `dbo.RetailCleaned` to `RetailCleaned.csv` for the notebook.
The supplied notebook currently reads `RetailCleaned.csv` with `header=None`,
so export without column headers, or adjust the notebook's read step if you
export with headers.

Do not commit the raw CSVs or generated Excel extracts: together they are large
and can be re-created from the public source and SQL workflow.
