# Marketing Campaign Analysis (iFood)

Analysis of six marketing campaigns for 2,240 customer records (2,058 after removing duplicates): which campaigns converted best,
which segments respond best, and who the next campaign should target.

## Repository contents
| File | Purpose |
|---|---|
| `analysis.ipynb` | Full analysis, runs top to bottom on the raw CSV |
| `queries.sql` | SQL for campaign rate, segment rate and campaign 6 profit |
| `cleaning_log.md` | Every cleaning change with rows affected |
| `report/report.pdf` | Report for the marketing manager |
| `data/raw/ml_project1_data.csv` | Raw data (place here) |

## How to run
1. Python 3.10+ is recommended.
2. Create and activate a virtual environment:
   - macOS/Linux: `python -m venv .venv && source .venv/bin/activate`
   - Windows: `python -m venv .venv` then `.venv\Scripts\activate`
3. `pip install -r requirements.txt`
4. Put `ml_project1_data.csv` in `data/raw/`. Check its separator, since some versions use tabs or semicolons.
5. `jupyter notebook analysis.ipynb`, then Kernel > Restart & Run All.
   Or headless: `jupyter nbconvert --to notebook --execute analysis.ipynb`
6. The last notebook cell builds the report PDF at `report/report.pdf` (uses reportlab).

## Definitions
See the task brief: conversion, conversion rate, total spend, campaign profit.
