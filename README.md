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

<p align="center">
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="Dashboard/Screens/Dashboard_overview.png" alt="AI tools market dashboard: tools per category and visits per category" width="100%" /></a>
</p>

### What it answers

- **Where the competition is thinnest.** Developer Tools is the most crowded category with 58 of the 500 tools, ahead of Marketing (35) and Image Generation (33).
- **What the market charges.** The median starting price is $24 a month, with 252 tools on paid plans, 207 freemium, and the rest free or pay-per-use.
- **Whether API access shows up in price.** 397 of the 500 tools ship an API, and the SQL compares average starting price for tools with and without one.
- **Where the attention goes.** Estimated monthly traffic totals 5.95 billion visits, and five Conversational AI tools account for 2.82 billion of it.

### How it was built

`Data/top100_ai_tools_2026.csv` holds the 500-tool dataset, shaped in pandas; `SQL/AI_tools_exploration.sql` covers top tools by traffic and tools per category, and `SQL/AI_tools_category_analysis.sql` adds category and API benchmarks, including average price by API availability; `Dashboard/AI_tools_dashboard.xlsx` holds the Power Query steps, the model and the dashboard sheet; `index.html` renders the web dashboard.

### Data source and limits

`Data/top100_ai_tools_2026.csv` holds 500 tools with no missing values, but the repository does not record where the list came from or how each field was collected. Traffic and active users are estimates, as their column names say (`Monthly_Traffic_Est`, `Active_Users_Est`), and they are the only volume figures in the file, so the 5.95 billion visits measure estimated attention rather than measured traffic. `User_Rating` (3.8 to 4.8) and `Agentic_Capability_Score` arrive with the file without a stated scale or source, so they are reported as supplied and not treated as independent measurements. `Starting_Price_USD` is an entry price, and 71 tools carry a zero, so the median of $24 describes the cheapest paid tier rather than what a team would spend. The analysis describes the shape of this list, not the market as a whole.

<p align="center">
  <a href="https://github.com/almdawyabrahym0-pixel/AI-tools-market-analysis"><img src="https://img.shields.io/badge/Repository-121828?style=for-the-badge&logo=github&logoColor=white" alt="Repository" /></a>
  <a href="https://almdawyabrahym0-pixel.github.io/AI-tools-market-analysis/"><img src="https://img.shields.io/badge/Live_dashboard-e11d48?style=for-the-badge&logo=githubpages&logoColor=white" alt="Live dashboard" /></a>
  <a href="https://almdawyabrahym0-pixel.github.io/Portfolio/"><img src="https://img.shields.io/badge/Portfolio-0a0d14?style=for-the-badge&logo=googlechrome&logoColor=e11d48" alt="Portfolio" /></a>
</p>
