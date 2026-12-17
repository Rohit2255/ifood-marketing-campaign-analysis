# Marketing Campaign Analysis (iFood)

Analysis of six marketing campaigns for 2,240 customer records (2,058 after removing duplicates): which campaigns converted best,
which customer segments respond best, and who the next campaign should target to make a profit.

## Key findings
- **Campaign 6 converted best:** 15.2% (95% CI 13.7% to 16.8%), about twice the best earlier campaign. Campaign 2 was clearly the worst (1.3%). Campaigns 1, 3, 4 and 5 cannot be told apart.
- **Campaign 6 lost money:** contacting all 2,058 customers gave a profit of -2,731. Break-even needs a 27.3% conversion rate (cost 3 per contact, revenue 11 per conversion).
- **Best target group:** top income quartile with no children at home, 353 customers, 34.6% conversion (95% CI 29.8% to 39.7%), profit +283 if the rate repeats. This is estimated on the same data used to pick the group, so a small pilot is advised.

## Repository contents
| File | Purpose |
|---|---|
| `analysis.ipynb` | Full analysis, runs top to bottom on the raw CSV |
| `queries.sql` | SQL for campaign conversion rate, segment conversion rate and campaign 6 profit |
| `cleaning_log.md` | Every cleaning change with the number of rows affected |
| `report/report.pdf` | Report for the marketing manager (5 pages) |
| `figures/` | Charts used in the report |
| `data/raw/ml_project1_data.csv` | Raw data (comma-separated), included in the repository |

## How to run
Run everything from the repository root (paths are relative).
1. Python 3.10 or newer is recommended.
2. Create and activate a virtual environment:
   - macOS/Linux: `python -m venv venv && source venv/bin/activate`
   - Windows: `python -m venv venv` then `venv\Scripts\activate`
3. `pip install -r requirements.txt`
4. `jupyter notebook analysis.ipynb`, then Kernel > Restart & Run All.
   Or headless: `jupyter nbconvert --to notebook --execute --inplace analysis.ipynb`
5. The last notebook cell builds the report PDF at `report/report.pdf` (uses reportlab).
   The notebook also creates `data/processed/campaigns.db` (SQLite) and rewrites `queries.sql` and `cleaning_log.md`.

## Definitions
- **Conversion:** the customer accepted the campaign's offer (value 1). Every customer is treated as contacted in every campaign.
- **Conversion rate:** conversions divided by customers contacted, with a 95% Wilson confidence interval.
- **Total spend:** the sum of the six `Mnt*` columns.
- **Campaign profit:** conversions x `Z_Revenue` (11) minus customers contacted x `Z_CostContact` (3). Only campaign 6 has cost and revenue data.
- **High-performing segment:** at least 50 customers and a campaign 6 conversion rate significantly higher than the rest of the customers (chi-square test, p < 0.05).
- **Segments:** age band (reference year 2014), income quartile, education, marital status, children at home (0 or 1+), tenure, and income quartile x children.