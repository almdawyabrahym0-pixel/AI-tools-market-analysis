<p align="center">
  <img src="assets/hero.svg" alt="AI tools market banner: 500 tools, 22 categories, 5.95 billion monthly visits, 47 percent of traffic in five chat tools" width="100%" />
</p>

<p align="center">
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="https://img.shields.io/badge/Live_dashboard-e11d48?style=for-the-badge&logo=githubpages&logoColor=white" alt="Live dashboard" /></a>
  <img src="https://img.shields.io/badge/Python-121828?style=for-the-badge&logo=python&logoColor=e11d48" alt="Python" />
  <img src="https://img.shields.io/badge/SQL_Server-121828?style=for-the-badge&logo=microsoftsqlserver&logoColor=e11d48" alt="SQL Server" />
  <img src="https://img.shields.io/badge/Excel-121828?style=for-the-badge&logo=microsoftexcel&logoColor=e11d48" alt="Excel" />
  <img src="https://img.shields.io/badge/rows-500-e11d48?style=for-the-badge" alt="500 rows" />
</p>

<p align="center">
  Five hundred AI tools in one CSV. This is what its own numbers say about pricing, attention, ratings and capability, and where those numbers stop being trustworthy.
</p>

---

## Contents

| | |
|---|---|
| [The short version](#the-short-version) | Six numbers, and what each one means |
| [Where the attention goes](#where-the-attention-goes) | Five tools hold 55% of the traffic |
| [Category crowding](#category-crowding) | The busiest category is not the loudest |
| [What the market charges](#what-the-market-charges) | Median $24, and 71 rows at zero |
| [API access and price](#api-access-and-price) | A 26% higher median, on 397 tools |
| [Ratings that barely move](#ratings-that-barely-move) | 76% of the file sits in a 0.4 band |
| [The agentic label](#the-agentic-label) | What the score actually separates |
| [Release years](#release-years) | The 2023 vintage and 57 older tools |
| [Two columns that disagree](#two-columns-that-disagree) | Visits per user from 0.8 to 1,336 |
| [What this does not claim](#what-this-does-not-claim) | The limits, stated plainly |
| [Data source](#data-source-date-and-licence) | Where the file comes from, and what is not recorded |
| [Data quality tests](#data-quality-tests) | Ten checks and their results |
| [Structure and how to run](#structure-and-how-to-run) | What is in the repo, and how to rerun it |

---

## The short version

| Number | What it means |
|---|---|
| **500 tools, 22 categories, 162 sub-categories** | The file is a ranked list, `Rank` 1 to 500 with no gaps, one row per tool. |
| **5.95 billion monthly visits** | Estimated, not measured. Five tools take 3.30 billion of it (55.5%). |
| **$24.00 median starting price** | The cheapest paid tier, not what a team spends. 71 rows carry a zero. |
| **397 of 500 ship an API** | Their median starting price is 24.33 against 19.23 for the 103 without one. |
| **381 of 500 rated 4.0 to 4.4** | A 0.4-wide band inside a range that runs 3.8 to 4.8. The rating column barely separates anything. |
| **115 tools released in 2023** | The single biggest vintage in the file; 57 tools predate 2020. |

The rest of this README takes each of those in turn, with the chart it comes from.

---

## Where the attention goes

<p align="center"><img src="assets/traffic-concentration.png" alt="Bar chart of the eight tools with the most estimated monthly visits: ChatGPT 1,800 million, Gemini 500 million, Canva AI 500 million, Character.AI 300 million, Claude 200 million, Google Workspace AI 200 million, Perplexity AI 100 million, Grammarly 100 million" width="100%" /></p>

- The top five tools hold **3,300,000,000 of 5,949,447,051** estimated monthly visits, **55.5%** of the file.
- **ChatGPT alone holds 1.8 billion**, roughly 30% of the total and more than the next four combined.
- Four of the top five are conversational assistants. The fifth, **Canva AI**, is the only image tool in the group.
- The eight tools above account for 3.70 billion visits; the remaining 492 tools share 2.25 billion.

## Category crowding

<p align="center"><img src="assets/category-tools-vs-traffic.png" alt="Scatter plot of the 22 categories: tools in the category against share of estimated traffic, with Conversational AI at 5 tools and 47 percent of traffic and Developer Tools at 58 tools and 3 percent" width="100%" /></p>

- **Developer Tools is the most crowded category with 58 tools**, ahead of Marketing (35), Image Generation (33), Audio & Voice (32) and Writing & Content (32).
- **Conversational AI holds 47.4% of all traffic with five entries.** Developer Tools holds **3.1%** with 58.
- The two biggest non-chat traffic holders are **Image Generation at 13.8%** (33 tools) and **Productivity at 11.9%** (26 tools).
- Translation is the smallest category in the file: **one tool**.

The pattern is the obvious one, and worth stating because the chart makes the size of it plain: count of tools and share of attention are close to unrelated. A crowded category is a crowded shelf, not a crowded market.

## What the market charges

<p align="center"><img src="assets/price-by-model.png" alt="Bar chart of median starting price by pricing model: Paid 48.86 USD, Freemium 20.00 USD, and Free, Pay-per-use and API/Paid at zero" width="100%" /></p>

- Pricing model mix: **Paid 252, Freemium 207, Free 24, Pay-per-use 16, API/Paid 1**.
- Median starting price across all 500 rows is **$24.00**; the mean is **$61.62** and the maximum **$1,000**, so the mean is pulled by a long tail of expensive enterprise tiers.
- By model, the median is **$48.86 for Paid** and **$20.00 for Freemium**.
- **71 rows carry a price of zero**, and 23 of those are labelled Paid. That combination is in the source file, not a mistake in this analysis: a Paid label with a zero starting price most likely means "contact sales", but the file does not say so.
- One Free row carries a price above zero. It is reported as supplied.

The median is an entry price. A tool at $24 a month can still cost a team thousands once seats and usage tiers are added, and this file only records the entry point.

## API access and price

<p align="center"><img src="assets/api-vs-price.png" alt="Grouped bar chart of starting price for tools with and without an API: median 24.33 against 19.23 USD, mean 65.18 against 47.88 USD" width="100%" /></p>

- **397 tools ship an API, 103 do not.** The API flag has no other values in the file.
- Median starting price is **24.33 with an API** against **19.23 without**; the mean is **65.18** against **47.88**.
- That is a **26% higher median** for API tools. The gap is consistent in both the median and the mean, so it does not look like a single outlier.
- What the file cannot tell us is direction: whether API access is priced in, or whether tools that already charge more are the ones that build one.

## Ratings that barely move

<p align="center"><img src="assets/rating-compression.png" alt="Histogram of user ratings: the range runs 3.8 to 4.8, with 381 of 500 tools between 4.0 and 4.4" width="100%" /></p>

- Ratings run from **3.8 to 4.8** across 70 distinct values. No tool in the file is rated below 3.8.
- **381 of 500 (76%) sit between 4.0 and 4.4**, a band 0.4 wide.
- Correlation between rating and agentic capability score is **0.11**, and between starting price and rating **0.03**. Neither is a relationship worth acting on.
- This is the classic shape of a self-reported or platform-curated rating column. It ranks almost nothing, so it is reported here and not used to compare tools.

## The agentic label

<p align="center"><img src="assets/agentic-by-category.png" alt="Bar chart of mean agentic capability score by category: Agentic AI 9.41, Conversational AI 8.24, Automation 8.08, Finance AI 8.07, Cybersecurity AI 7.67, HR and Recruiting 7.56, Writing and Content 6.05, Web Builder 5.90, Video Generation 5.00, Audio and Voice 4.70, Image Generation 4.30, Translation 3.00" width="100%" /></p>

- Mean agentic capability score across the file is **6.61** out of 10.
- **Agentic AI leads at 9.41**, followed by Conversational AI (8.24) and Automation (8.08). **Translation trails at 3.00**, with Image Generation (4.30) and Audio & Voice (4.70) next.
- The ordering is sensible: categories whose product is a sequence of actions score above categories whose product is a single output.
- The file does not state the scale's origin or who assigned the scores, so this is reported as supplied. It is a useful relative ordering inside this list, not a benchmark against anything outside it.

## Release years

<p align="center"><img src="assets/release-years.png" alt="Bar chart of release years from 2009 to 2025, peaking at 115 tools in 2023" width="100%" /></p>

- Release years span **2009 to 2025**, and **57 tools predate 2020**.
- **2023 is the peak with 115 tools**, ahead of 2022 (93) and 2025 (74).
- The shape is what a 2026 snapshot of a fast-moving category should look like: a thin long tail of survivors, then a steep climb through 2021 to 2023, then a dip and a partial recovery.
- The dip after 2023 is not evidence of a slowdown. A 2026 snapshot under-samples the newest tools simply because they have had less time to reach a top-500 list, and the file does not explain its own inclusion rule.

## Two columns that disagree

<p align="center"><img src="assets/users-vs-traffic.png" alt="Log-log scatter of estimated monthly visits against estimated active users for 500 tools, annotated at Jinx Forge 1,336 visits per user, Brandwatch AI 1,000, and Slack AI 0.8" width="100%" /></p>

- The two volume columns correlate at **0.86**, which looks reassuring until you divide one by the other.
- Visits per user runs from **0.8 (Slack AI)** to **1,336 (Jinx Forge)**, with Brandwatch AI at 1,000 and Pylon Plus at 710.
- A tool cannot plausibly serve 1,336 monthly visits per active user. Either the user estimate is far too low, the traffic estimate is far too high, or the two columns were collected on different bases.
- Both columns are named as estimates. They are used here for shape and concentration, never as a claim about a specific tool's audience. Any per-tool figure from these columns would need an independent source before it could be repeated.

## What this does not claim

- **It does not describe the AI market.** It describes a list of 500 tools, chosen by a rule the repository does not record.
- **It does not measure traffic or users.** Both are estimates (`Monthly_Traffic_Est`, `Active_Users_Est`), and the ratio between them is not plausible for every row.
- **It does not rank quality.** `User_Rating` compresses 76% of the file into a 0.4 band, and the agentic score arrives without a stated scale or source.
- **It does not price a purchase.** `Starting_Price_USD` is an entry price, 71 rows are zero, and 23 Paid rows are zero. Real cost depends on seats, usage and contract terms that are not in the file.
- **It does not prove any vendor's claim.** Descriptions and category labels come with the file; nothing here was checked against a vendor's own site.
- **It does not cover time.** This is one snapshot. No trend, growth rate or seasonality can be read from a single column of release years and one traffic estimate per tool.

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

The file is named `top100_ai_tools_2026.csv` but holds 500 tools. The name is left as it is and the count is stated here rather than renamed silently.

The full record, including what is and is not in the repository, is in [`docs/DATA_SOURCE.md`](docs/DATA_SOURCE.md).

## Data quality tests

Run of record: a fresh run on 30 December 2026 against `Data/top100_ai_tools_2026.csv`.

| Check | Result |
|---|---|
| Row count | 500 tools |
| Duplicate rows and repeated tool names | 0 duplicates |
| Missing cells | 0 nulls anywhere in the file |
| Rank column | exactly 1 to 500, no gaps |
| `API_Available` domain | Yes 397, No 103, nothing else |
| `Starting_Price_USD` | non-negative, 71 zeros, median 24.00, max 1,000 |
| `Monthly_Traffic_Est` | positive in every row, total 5,949,447,051 |
| `User_Rating` | 3.8 to 4.8, 70 distinct values |
| `Primary_Category` | 22 values, largest Developer Tools at 58 |
| `Pricing_Model` | Paid 252, Freemium 207, Free 24, Pay-per-use 16, API/Paid 1 |

Every check, with the method and what it does not cover, is in [`docs/DATA_QUALITY_CHECKS.md`](docs/DATA_QUALITY_CHECKS.md). Run `python scripts/check_repo.py` to repeat them in one command.

## Structure and how to run

<p align="center">
  <img src="docs/ARCHITECTURE.svg" alt="Pipeline: one CSV of 500 tools, pandas shaping, SQL Server queries, Excel dashboard and a static page" width="100%" />
</p>

```
AI-tools-market-analysis/
├── Data/
│   ├── top100_ai_tools_2026.csv      # 500 tools, 13 fields
│   └── top100_ai_tools_2026.xlsx     # same table as a workbook
├── SQL/
│   ├── AI_tools_exploration.sql      # top tools by traffic, tools per category
│   └── AI_tools_category_analysis.sql# category and API benchmarks
├── Dashboard/
│   ├── AI_tools_dashboard.xlsx       # Power Query steps, model, dashboard sheet
│   └── Screens/                      # dashboard screenshots
├── assets/                           # the eight charts and the banner in this README
├── docs/                             # data source, quality checks, runbook, architecture
├── scripts/check_repo.py             # re-runs the checks above
└── index.html                        # static web dashboard
```

The file is flat and complete, so the work is comparison: category crowding, price tiers, API access and where the attention goes.

```bash
pip install pandas openpyxl
python -c "import pandas as pd; print(pd.read_csv('Data/top100_ai_tools_2026.csv').shape)"
python scripts/check_repo.py
```

The full walkthrough, including the SQL Server load and the dashboard rebuild, is in [`docs/RUNBOOK.md`](docs/RUNBOOK.md).

## Dashboard

<p align="center">
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="Dashboard/Screens/web_overview.png" alt="AI tools market dashboard, live page: tools and visits per category" width="100%" /></a>
</p>
<p align="center">
  <img src="Dashboard/Screens/web_detail.png" alt="AI tools market dashboard, live page: pricing model mix, starting price with and without an API, traffic concentration" width="100%" />
</p>
<p align="center"><sub>Screenshots captured from the live page on 30 December 2026, 2400 px wide.</sub></p>

## Documentation

- [`docs/DATA_SOURCE.md`](docs/DATA_SOURCE.md) - where the data comes from, its period, size and licence.
- [`docs/DATA_QUALITY_CHECKS.md`](docs/DATA_QUALITY_CHECKS.md) - every check run against the files, with its result.
- [`docs/RUNBOOK.md`](docs/RUNBOOK.md) - setup, data, pipeline, SQL load and dashboard rebuild.
- [`docs/ARCHITECTURE.svg`](docs/ARCHITECTURE.svg) - the pipeline diagram used above.

<p align="center">
  <a href="https://github.com/almdawyabrahym0-pixel/AI-tools-market-analysis"><img src="https://img.shields.io/badge/Repository-121828?style=for-the-badge&logo=github&logoColor=white" alt="Repository" /></a>
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="https://img.shields.io/badge/Live_dashboard-e11d48?style=for-the-badge&logo=githubpages&logoColor=white" alt="Live dashboard" /></a>
  <a href="https://almdawyabrahym0-pixel.github.io/Portfolio/"><img src="https://img.shields.io/badge/Portfolio-0a0d14?style=for-the-badge&logo=googlechrome&logoColor=e11d48" alt="Portfolio" /></a>
</p>
