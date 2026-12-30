<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=24&duration=2600&pause=900&color=E11D48&center=true&vCenter=true&width=760&height=44&lines=AI+Tools+Market+Analysis" alt="AI Tools Market Analysis" />
</p>

<p align="center">
  Pricing, ratings, API access and traffic across the top 500 AI tools of 2026, benchmarked by category.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-121828?style=for-the-badge&logo=python&logoColor=e11d48" alt="Python" />
  <img src="https://img.shields.io/badge/SQL_Server-121828?style=for-the-badge&logo=microsoftsqlserver&logoColor=e11d48" alt="SQL Server" />
  <img src="https://img.shields.io/badge/Excel-121828?style=for-the-badge&logo=microsoftexcel&logoColor=e11d48" alt="Excel" />
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="https://img.shields.io/badge/Live_dashboard-e11d48?style=for-the-badge&logo=githubpages&logoColor=white" alt="Live dashboard" /></a>
</p>

## The business problem

- **Where the competition is thinnest.** Developer Tools is the most crowded category with 58 of the 500 tools, ahead of Marketing (35) and Image Generation (33).
- **What the market charges.** The median starting price is $24 a month, with 252 tools on paid plans, 207 freemium, and the rest free or pay-per-use.
- **Whether API access shows up in price.** 397 of the 500 tools ship an API, and the SQL compares average starting price for tools with and without one.
- **Where the attention goes.** Estimated monthly traffic totals 5.95 billion visits, and five Conversational AI tools account for 2.82 billion of it.

## Data source, date and licence

| | |
|---|---|
| Dataset | Top 500 AI tools of 2026 with pricing, ratings, API access and estimated traffic |
| Publisher | Not recorded in the repository |
| Link | None recorded |
| Licence | Not recorded |
| Period | A 2026 snapshot; release years in the file run from 2009 to 2025 |
| Size | 500 tools, 13 fields |
| Grain | One row per tool |
| Provenance status | Not recorded: the repository does not say where the list came from or how each field was collected |

**Fields:** rank, tool name, primary and sub category, pricing model, starting price, estimated monthly traffic, user rating, agentic capability score, API availability, release year, estimated active users, description.

The full record, including what is and is not in the repository, is in [`docs/DATA_SOURCE.md`](docs/DATA_SOURCE.md).

## Structure and how to run

<p align="center">
  <img src="docs/ARCHITECTURE.svg" alt="AI tools market architecture: one CSV of 500 tools, pandas shaping, SQL Server queries, Excel dashboard and static page" width="100%" />
</p>

The file is flat and complete, so the work is comparison: category crowding, price tiers, API access and where the attention goes. Two query files hold the SQL, one for exploration and one for category and API benchmarks, and the page and the workbook read the same aggregates.
`Data/top100_ai_tools_2026.csv` holds the 500-tool dataset, shaped in pandas; `SQL/AI_tools_exploration.sql` covers top tools by traffic and tools per category, and `SQL/AI_tools_category_analysis.sql` adds category and API benchmarks, including average price by API availability; `Dashboard/AI_tools_dashboard.xlsx` holds the Power Query steps, the model and the dashboard sheet; `index.html` renders the web dashboard.

```bash
pip install pandas openpyxl
python -c "import pandas as pd; print(pd.read_csv('Data/top100_ai_tools_2026.csv').shape)"
```

The full walkthrough, including the data step and any SQL load, is in [`docs/RUNBOOK.md`](docs/RUNBOOK.md).

## Data quality tests

Run of record: a fresh run on 30 December 2026 against `Data/top100_ai_tools_2026.csv`.

- **Row count** - tools in the file: 500
- **Duplicate rows** - exact duplicate rows and repeated tool names: 0 duplicates
- **Missing cells** - nulls anywhere in the file: 0 cells
- **API flag domain** - values in `API_Available`: Yes 397, No 103, nothing else
- **Price range** - `Starting_Price_USD`: non-negative, 71 zeros, median 24
- **Traffic** - `Monthly_Traffic_Est`: positive in every row, total 5,949,447,051 visits
- **Rating range** - `User_Rating`: 3.8 to 4.8
- **Category mix** - `Primary_Category` counts: Developer Tools 58, Marketing 35, Image Generation 33, Audio and Voice 32, Writing and Content 32
- **Pricing mix** - `Pricing_Model` counts: Paid 252, Freemium 207, Free 24, Pay-per-use 16, API/Paid 1
- **File name** - file name against contents: the file is named `top100_ai_tools_2026.csv` but holds 500 tools; the name is left as it is and the count is stated here

Every check, with the method and what it does not cover, is in [`docs/DATA_QUALITY_CHECKS.md`](docs/DATA_QUALITY_CHECKS.md).

## Results and limits

`Data/top100_ai_tools_2026.csv` holds 500 tools with no missing values, but the repository does not record where the list came from or how each field was collected. Traffic and active users are estimates, as their column names say (`Monthly_Traffic_Est`, `Active_Users_Est`), and they are the only volume figures in the file, so the 5.95 billion visits measure estimated attention rather than measured traffic. `User_Rating` (3.8 to 4.8) and `Agentic_Capability_Score` arrive with the file without a stated scale or source, so they are reported as supplied and not treated as independent measurements. `Starting_Price_USD` is an entry price, and 71 tools carry a zero, so the median of $24 describes the cheapest paid tier rather than what a team would spend. The analysis describes the shape of this list, not the market as a whole.



## Dashboard

<p align="center">
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="Dashboard/Screens/web_overview.png" alt="AI tools market dashboard, live page: tools and visits per category" width="100%" /></a>
</p>
<p align="center">
  <img src="Dashboard/Screens/web_detail.png" alt="AI tools market dashboard, live page: pricing model mix, starting price with and without an API, traffic concentration" width="100%" />
</p>
<p align="center"><sub>Screenshots captured from the live page on 30 December 2026, 2400 px wide.</sub></p>

## Reproducing the results

```bash
pip install pandas openpyxl
python -c "import pandas as pd; print(pd.read_csv('Data/top100_ai_tools_2026.csv').shape)"
```

The full walkthrough, including the data step and the SQL Server load, is in
[`docs/RUNBOOK.md`](docs/RUNBOOK.md).

## Documentation

- [`docs/DATA_SOURCE.md`](docs/DATA_SOURCE.md) - where the data comes from, its period, size and licence.
- [`docs/DATA_QUALITY_CHECKS.md`](docs/DATA_QUALITY_CHECKS.md) - every check run against the files, with its result.
- [`docs/RUNBOOK.md`](docs/RUNBOOK.md) - setup, data, pipeline, SQL load and dashboard rebuild.

<p align="center">
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="Dashboard/Screens/Dashboard_overview.png" alt="AI tools market dashboard: tools per category and visits per category" width="100%" /></a>
</p>

- [`docs/DATA_SOURCE.md`](docs/DATA_SOURCE.md) - where the data comes from, its period, size and licence.
- [`docs/DATA_QUALITY_CHECKS.md`](docs/DATA_QUALITY_CHECKS.md) - every check run against the files, with its result.
- [`docs/RUNBOOK.md`](docs/RUNBOOK.md) - setup, data, pipeline, SQL load and dashboard rebuild.
- [`docs/ARCHITECTURE.svg`](docs/ARCHITECTURE.svg) - the pipeline diagram used above.

Run `python scripts/check_repo.py` to re-check the data and the documentation contract; the same script is
ready as a GitHub Actions job in `scripts/ci/checks.yml`.

<p align="center">
  <a href="https://github.com/almdawyabrahym0-pixel/AI-tools-market-analysis"><img src="https://img.shields.io/badge/Repository-121828?style=for-the-badge&logo=github&logoColor=white" alt="Repository" /></a>
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="https://img.shields.io/badge/Live_dashboard-e11d48?style=for-the-badge&logo=githubpages&logoColor=white" alt="Live dashboard" /></a>
  <a href="https://almdawyabrahym0-pixel.github.io/Portfolio/"><img src="https://img.shields.io/badge/Portfolio-0a0d14?style=for-the-badge&logo=googlechrome&logoColor=e11d48" alt="Portfolio" /></a>
</p>
