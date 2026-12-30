# Data source

Everything the dashboard reports starts here. This page records where the data came from, what
period it covers, how much of it there is, and what the licence allows.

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

## What is in this repository

The 500-tool CSV, the two SQL query files, the Excel dashboard with its Power Query steps and the static page.

## What is not in this repository

The collection method behind every field, including how traffic and active users were estimated.

## Known limits of the source

- Traffic and active users are estimates, as their column names say.
- `User_Rating` (3.8 to 4.8) and `Agentic_Capability_Score` arrive without a stated scale or source.
- `Starting_Price_USD` is an entry price and 71 tools carry a zero, so the median describes the cheapest paid tier.
- The file describes this list, not the AI market.

*Source page checked 30 December 2026. If a line above says the source is not recorded, that is the honest
state of the repository: it is not a gap to fill with a guess.*
