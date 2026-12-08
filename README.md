# Unicorn Analysis: How GenAI Accelerated Global Unicorn Growth

## Project Question
How has GenAI accelerated the growth of new unicorns globally between 2007 and 2025?

## Summary
This project analyzes 1,664 private companies that reached a valuation of USD 1B or more. It looks at three angles:
1. **Growth over time:** how many new unicorns join each year, GenAI versus other industries
2. **Geographic spread:** where GenAI unicorns are concentrated
3. **Valuation magnitude:** whether GenAI unicorns are worth more than others

## Key Findings

1. **GenAI went from 2 new unicorns in 2018 to 43 in 2025.** No GenAI company joined in 2020. Since 2021 the count has risen every year: 4, 6, 16, 28, 43.
2. **Growth was strongest in 2023.** New GenAI unicorns grew 167% from 2022 to 2023 (6 to 16), then 75% in 2024 and 54% in 2025.
3. **Time and GenAI counts move together.** The correlation between year and new GenAI unicorns is 0.881 across the 8 years from 2018 to 2025 (2020 counted as zero). That is a strong positive relationship, but with only 8 data points it describes the trend and does not prove what caused it.
4. **GenAI unicorns are worth more on average.** Average 2025 valuation: GenAI USD 13.1B, Autonomous USD 4.6B, Other USD 3.7B, AI USD 2.9B, Biotech USD 2.2B. Averages can be pulled up by a few very large companies.
5. **GenAI unicorns are concentrated in the United States.** 80 of the 101 GenAI unicorns in the dataset are US-based.

**Live dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/anantha.sutheswan/viz/UnicornAnalysis_17967065005400/Dashboard)

## Tools and Pipeline

| Step | Tool | What it does | File |
|------|------|--------------|------|
| 1 | Python (pandas) | Cleans the raw Excel data: fixes data types, fills blank industries with "Other", drops junk rows | `notebooks/01_eda.ipynb` |
| 2 | Python (sqlite3) | Loads the cleaned data into a SQLite database | `scripts/01_load_to_sqlite.py` |
| 3 | SQL | Answers the three analysis angles | `scripts/02_angle1.sql`, `02_angle2.sql`, `02_angle3.sql` |
| 4 | Python (pandas) | Runs a SQL file against the database and prints the result | `scripts/02_run_queries.py` |
| 5 | R (dplyr) | Calculates GenAI year-over-year growth and the year/GenAI-count correlation | `scripts/04_analysis.R` |
| 6 | Tableau | Dashboard combining the three angles | Published dashboard |

## Project Structure

- `data/`: raw data, never modified
- `notebooks/`: data exploration and cleaning
- `scripts/`: SQL, Python and R code
- `output/`: cleaned data and the SQLite database

## Limitations

- **"Other" is not a real industry.** The source only tags GenAI, AI, Biotech and Autonomous companies. Most companies are untagged and were grouped as "Other", so some of them may in fact have AI activity.
- **38 companies were dropped** (about 2% of the data) because they have no join date and can't be placed on the timeline.
- **Average valuations only include companies with a 2025 valuation.** Some companies have no 2025 value in the source, so they are left out of the average for their industry. A few very large companies can also pull an average up, which matters most for GenAI.
- **The correlation uses 8 yearly data points** (2018 to 2025, with 2020 counted as zero). It shows that the year and the GenAI count move together, not why.
- **Valuations and industry labels come from the source and were not independently verified.**

## Data Source

- **Dataset:** Startup Unicorns
- **Source:** Michael de la Maza, [Kaggle](https://www.kaggle.com/datasets/michaeldelamaza/startup-unicorns)
- **Licence:** MIT