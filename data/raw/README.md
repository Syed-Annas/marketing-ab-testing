# Dataset Instructions

## Data Source

This project uses Kevin Hillstrom's MineThatData E-Mail
Analytics and Data Mining Challenge (2008).

The dataset contains 64,000 customers from a randomized
email marketing experiment with three experimental groups:

- No E-Mail (Control)
- Mens E-Mail (Treatment 1)
- Womens E-Mail (Treatment 2)

## Download Instructions

1. Visit the original dataset source:

   https://blog.minethatdata.com/2008/03/

2. Download the original experiment CSV.
3. Rename the file to `hillstrom.csv`.
4. Place the file in `data/raw/`.

## Data Preparation

Run `notebooks/01_data_validation.ipynb` to validate
the original dataset and generate the processed dataset:

`data/processed/hillstrom_clean.csv`

## Data Dictionary

| Column | Description |
|---|---|
| recency | Months since last purchase |
| history_segment | Historical spending category |
| history | Spending in the previous year |
| mens | Previous men's merchandise purchase |
| womens | Previous women's merchandise purchase |
| zip_code | Customer location category |
| newbie | New customer indicator |
| channel | Historical purchasing channel |
| segment | Randomized experimental group |
| visit | Website visit indicator |
| conversion | Purchase indicator |
| spend | Spending during the experiment |

## Data Usage

The original and processed customer-level datasets are
excluded from this repository because redistribution
terms have not been confirmed.

All findings are based on the original experimental
data rather than synthetic customer records.

## Credit

Kevin Hillstrom — MineThatData (2008).