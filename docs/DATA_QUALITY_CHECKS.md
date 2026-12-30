# Data quality checks

**Run of record:** a fresh run on 30 December 2026 against `Data/top100_ai_tools_2026.csv`.

**Method:** pandas read of the CSV, then row, duplicate, missing, domain and range checks.

| # | Check | What it tests | Result |
|---:|---|---|---|
| 1 | Row count | tools in the file | 500 |
| 2 | Duplicate rows | exact duplicate rows and repeated tool names | 0 duplicates |
| 3 | Missing cells | nulls anywhere in the file | 0 cells |
| 4 | API flag domain | values in `API_Available` | Yes 397, No 103, nothing else |
| 5 | Price range | `Starting_Price_USD` | non-negative, 71 zeros, median 24 |
| 6 | Traffic | `Monthly_Traffic_Est` | positive in every row, total 5,949,447,051 visits |
| 7 | Rating range | `User_Rating` | 3.8 to 4.8 |
| 8 | Category mix | `Primary_Category` counts | Developer Tools 58, Marketing 35, Image Generation 33, Audio and Voice 32, Writing and Content 32 |
| 9 | Pricing mix | `Pricing_Model` counts | Paid 252, Freemium 207, Free 24, Pay-per-use 16, API/Paid 1 |
| 10 | File name | file name against contents | the file is named `top100_ai_tools_2026.csv` but holds 500 tools; the name is left as it is and the count is stated here |

## What these checks mean

The fields that arrive without a scale are described, not scored: ratings and agentic scores are reported as supplied, and traffic is called estimated wherever it appears, because the column names say so.

## What is not checked

- No source or licence, so the list cannot be cited.
- Estimated traffic and users cannot be validated against any publisher figure.
- Nothing in the file describes retention, churn or revenue.
