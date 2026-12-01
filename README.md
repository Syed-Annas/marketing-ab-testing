# Marketing Campaign A/B/N Testing

An end-to-end statistical experimentation project evaluating promotional email campaigns using randomized experimental data from 64,000 retail customers.

## Business Problem

Determine whether promotional email campaigns generate incremental customer conversions and revenue, and whether personalized targeting improves campaign effectiveness.

## Experimental Groups

| Group | Intervention |
|---|---|
| Control | No E-Mail |
| Treatment 1 | Mens E-Mail |
| Treatment 2 | Womens E-Mail |

## Key Findings

- Highest observed conversion campaign: **Mens E-Mail**
- Highest conversion rate: **1.2531%**
- Highest observed revenue per customer: **$1.4226**
- Overall chi-square p-value: **1.002003e-12**

| Campaign | Conversion Lift | Holm-Adjusted P-value | Revenue Lift per Customer |
|---|---:|---:|---:|
| Mens E-Mail | 0.6805 pp | 4.569671e-13 | $0.7698 |
| Womens E-Mail | 0.3111 pp | 3.142103e-04 | $0.4244 |

## Analytical Workflow

1. Data validation and experiment design
2. SQL-based campaign performance analysis
3. Sample Ratio Mismatch and customer balance assessment
4. Chi-square and two-proportion Z-tests
5. Holm multiple comparison correction
6. Confidence interval estimation
7. Statistical power and minimum detectable effect
8. Bootstrap revenue analysis
9. Heterogeneous treatment effect analysis
10. Holdout policy evaluation

## Technology Stack

- Python, Pandas, NumPy
- DuckDB and SQL
- SciPy and Statsmodels
- Scikit-learn
- Matplotlib and Seaborn
- Jupyter Notebook

## Repository Structure

- `notebooks/` - Complete analytical workflow
- `sql/` - Business metrics and segmentation queries
- `reports/` - Statistical outputs and experiment reports
- `visuals/` - Statistical visualizations
- `data/` - Raw and processed dataset files

## Reproducing the Analysis

1. Create a Python virtual environment.
2. Install dependencies:

   ```bash
   pip install -r requirements.txt
   ```

3. Place the Hillstrom dataset at `data/raw/hillstrom.csv`.
4. Execute notebooks `01` through `06` in order.

## Personalized Strategy

The holdout evaluation found insufficient evidence that personalization improves revenue over the uniform strategy.

## Limitations

- Historical experiment conducted in 2008
- Outcomes measured over two weeks
- Campaign costs and profit margins are unavailable
- Incremental revenue is not incremental profit
- Subgroup findings are exploratory
- Personalized targeting requires prospective validation

## Report

[Read the complete experiment report](reports/final_experiment_report.md)

## Data Source

Kevin Hillstrom, [MineThatData E-Mail Analytics and Data Mining Challenge](https://blog.minethatdata.com/2008/03/)
