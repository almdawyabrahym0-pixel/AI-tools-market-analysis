# AI Tools Market Analysis

A market study of the top 500 AI tools in 2026: pricing, ratings, traffic and technical capability, turned into a dashboard.

## What the analysis answers

- Which categories are the most crowded, and where the competition is thinnest.
- Whether API availability shows up in pricing.
- Which tools hold a high user rating and high traffic at the same time.
- What revenue potential looks like from user base and starting price.

## How it was built

- **Python (Pandas)**: cleaning and shaping the dataset.
- **SQL Server (T-SQL)**: category benchmarking, filtering and revenue modelling queries.
- **Excel / Power BI**: the dashboard.

## Repository contents

| Path | What it is |
| --- | --- |
| `Data/top100_ai_tools_2026.csv` | The dataset of 500 tools: rank, category, pricing model, starting price, traffic, rating, API availability, release year |
| `Data/top100_ai_tools_2026.xlsx` | The same dataset as a workbook |
| `SQL/AI_tools_exploration.sql` | Exploratory queries: top tools by traffic, tools per category, oldest and newest tool in each category |
| `SQL/AI_tools_category_analysis.sql` | Category and API statistics with the joins used for revenue modelling |
| `Dashboard/AI_tools_dashboard.xlsx` | The dashboard workbook: Power Query steps, the model and the dashboard sheet |

## Author

Ibrahim Al-Maadawi, data analyst.
