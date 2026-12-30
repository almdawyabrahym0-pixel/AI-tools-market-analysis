# Runbook: from nothing to the dashboard

Every command below is written to run from a fresh clone on Windows, macOS or Linux. Where a step
needs the full dataset, it says so.

## 1. Prerequisites

- Python 3.10 or newer with pandas.
- Microsoft SQL Server only for the two query files.

## 2. Get the code

```bash
git clone https://github.com/almdawyabrahym0-pixel/AI-tools-market-analysis.git
cd AI-tools-market-analysis
```

## 3. Python environment

```bash
python -m venv .venv
# Windows
.venv\Scripts\activate
# macOS / Linux
source .venv/bin/activate
```

## 4. Install dependencies

```bash
pip install pandas openpyxl
```

## 5. Get the data

Nothing to download: `Data/top100_ai_tools_2026.csv` ships with the repository.

## 6. Run the pipeline

```bash
python -c "import pandas as pd; d=pd.read_csv('Data/top100_ai_tools_2026.csv'); print(d.shape)"
# the analysis itself lives in SQL/ and in the workbook's Power Query steps
```

## 7. Load the model (SQL Server, optional)

Import the CSV into SQL Server as a table, then run `SQL/AI_tools_exploration.sql` and `SQL/AI_tools_category_analysis.sql`.

## 8. Rebuild the dashboard page

```bash
No build step: `index.html` is a static page with its aggregates embedded.
```

## 9. Open it

- Static page: open `index.html`, or the [published version](https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/).
- Excel: open `Dashboard/AI_tools_dashboard.xlsx` and refresh the Power Query model.

## Troubleshooting

- **The table name in the SQL does not match.** Both query files expect the CSV imported as a table; check the name you used.
- **Prices look low.** They are entry prices; 71 tools are free at the entry tier.
