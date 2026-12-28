# Credit Card Risk & Default Analytics

> **Python · SQLite · Data Validation · Statistical Analysis · Logistic Regression**

A reproducible, AI-assisted portfolio case study exploring how historical repayment patterns are associated with next-month credit card default. The notebook has been run and validated against all **30,000 observations** in the original UCI dataset.

![Verified credit-risk findings: default rates by repayment history](assets/risk-summary.svg)

## Business question

Which repayment patterns are associated with default, and where should an analyst investigate further?

## Key findings

| Metric | Verified result |
|---|---:|
| Clients analysed | 30,000 |
| Next-month defaults | 6,636 (22.12%) |
| Default rate: latest status at least one month late | 50.29% (n = 6,818) |
| Default rate: other recorded statuses | 13.83% (n = 23,182) |
| Default rate: delays in all six months | 70.32% (n = 1,341) |
| Logistic regression held-out ROC-AUC | 0.728 |
| Recall at illustrative 0.5 threshold | 27.55% |

The historical difference of 36.46 percentage points between the latest repayment-status groups warrants further exploration. The model's modest recall makes it unsuitable for a stand-alone credit decision rule. These results are associations, not proof of causation or present-day lending advice.

## Workflow

1. Validate IDs, missing fields, target values and credit limits in Python.
2. Load the selected data into SQLite and analyse repayment status, six-month repayment histories and credit-limit quartiles.
3. Present results with charts and reconciled counts.
4. Evaluate a simple logistic regression baseline on a stratified held-out test set.
5. **Next step:** investigate repayment-delay rates within credit-limit groups.

## Repository contents

- [Credit_Card_Risk_Analytics.ipynb](Credit_Card_Risk_Analytics.ipynb): executed notebook with tables, charts and model evaluation.
- [analysis_queries.sql](analysis_queries.sql): reusable SQLite queries.
- [results/](results/): verified summary CSV files.
- [requirements.txt](requirements.txt): dependencies.

## Run

In a Python environment, install dependencies using `pip install -r requirements.txt jupyter`. Open the notebook and run all cells. The notebook downloads the original workbook from UCI if it is missing and regenerates the SQLite database, CSV results and chart. You can also open the notebook in Google Colab (install xlrd if required).

## Dataset & attribution

Yeh, I. (2009). *Default of Credit Card Clients* [Dataset]. UCI Machine Learning Repository. [DOI: 10.24432/C55S3H](https://doi.org/10.24432/C55S3H). [Source data and documentation](https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients). Licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

The records are historical customer observations from Taiwan (2005); monetary values are NT dollars. The workbook is downloaded directly from UCI rather than redistributing raw records in this repository. This is an educational, AI-assisted portfolio starter, not deployed work or a production lending system.