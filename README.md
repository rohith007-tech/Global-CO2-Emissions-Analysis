# Carbon Emission Analysis — SQL & Power BI

Analysis of global CO2 emissions using SQL for data cleaning/querying and Power BI for visualization.

## [View Dashboard](https://app.powerbi.com/reportEmbed?reportId=e4a54f5a-7b0d-4125-af48-fac183834e01&autoAuth=true&ctid=6232b055-76b9-4c13-9b88-b562ae7db6fb)

## What I did
- Cleaned and structured raw CSV data in SQL (renamed tables/columns, validated null values, split data into normalized tables by category)
- Wrote queries using aggregation (MIN, MAX, SUM), CTEs, and JOINs to calculate year-over-year emission changes per country
- Identified top emitters and highest/lowest per-capita emission trends (1975 vs 2017)
- Built an interactive Power BI dashboard with area charts, donut charts, multi-row cards, clustered column charts, and slicers for filtering by country/year
- Used Smart Narrative for dynamic summary text in the dashboard

## Key findings
- Oman had the highest increase in per-capita emissions (1975→2017)
- DPR Korea had the largest decrease in per-capita emissions over the same period
- Identified top 5 countries by total cumulative carbon emissions

## Datasets
**Carbon Emission Estimates** — [Kaggle / UN Environment Data](https://www.kaggle.com/datasets/vineethakkinapalli/united-nations-environment-data)
Country-level CO2 emissions (total and per capita), 1975–2017.

**Sector-wise Emission Reduction Potential** — [UNEP Six-Sector Solution](https://www.unep.org/interactive/six-sector-solution-climate-change/)
Estimated emission reduction potential across six industry sectors.

## Tools
SQL (PostgreSQL) — data cleaning, transformation, analysis
Power BI — dashboard design and visualization
