# NHS Referral to Treatment (RTT) Waiting Times Analysis — March 2026

Analysis of NHS England's Referral to Treatment waiting times data for March 2026, covering **183,400 rows** across every NHS trust, commissioner and specialty in England. The goal was to identify where the elective care backlog is worst, and drill into the root causes at the most affected trust.

## Key findings

- **Trauma & Orthopaedics** is the specialty with the largest waiting list in England, at **1.43 million** patients waiting.
- **Mid and South Essex NHS Foundation Trust** has by far the highest number of 52+ week breaches of any trust, at **40,316** — more than double the next-highest trust (Northern Care Alliance, 16,964).
- Within Mid and South Essex, the long-waiter problem is concentrated in **Trauma & Orthopaedics (4,514)**, **Ear, Nose & Throat (3,009)** and **Oral Surgery (1,859)**.

## Visuals

**Top 10 specialties by total patients waiting (England)**
![Top 10 specialties](images/top10_specialties.png)

**Top 10 trusts by 52+ week waiters**
![Top 10 trusts](images/top10_trusts_52plus.png)

**Mid and South Essex — breakdown by specialty**
![Mid and South Essex breakdown](images/mid_south_essex_breakdown.png)

## Methodology

1. **Source data**: NHS England's monthly RTT "Incomplete Provider" full extract for March 2026 — one row per provider / commissioner / specialty combination, with patient counts banded into weekly waiting columns (e.g. `Gt 52 To 53 Weeks SUM 1`).
2. **Exploration in Numbers**: Built pivot tables to get an initial view of specialties and trusts with the largest waiting lists.
3. **Validation in SQL**: Loaded the CSV into DB Browser for SQLite and rewrote the pivot logic as SQL (`SELECT`, `WHERE`, `GROUP BY`, `SUM`, `ORDER BY`) to independently confirm the findings — see [`sql/queries.sql`](sql/queries.sql).
4. **Drill-down**: Once Mid and South Essex was flagged as the worst-performing trust for 52+ week waits, ran a further query filtered to that trust and grouped by specialty to find where the backlog was concentrated.

The `results/` folder contains the actual output of each query, generated directly from the underlying data.

## Repo contents

```
├── README.md
├── sql/
│   └── queries.sql              # The 3 SQL queries used, with commentary
├── results/
│   ├── top10_specialties_total_waiting.csv
│   ├── top10_trusts_52plus_breaches.csv
│   └── mid_south_essex_specialty_breakdown.csv
└── images/
    ├── top10_specialties.png
    ├── top10_trusts_52plus.png
    └── mid_south_essex_breakdown.png
```

## Data source

This analysis uses publicly published data:
**NHS England, Consultant-led Referral to Treatment Waiting Times Data 2026-27**
https://www.england.nhs.uk/statistics/statistical-work-areas/rtt-waiting-times/rtt-data-2026-27/

The raw monthly extract is a large file (~80MB+) and is not stored in this repository — download it directly from the link above (look for the "Provider" incomplete pathway extract for March 2026) if you want to reproduce the analysis from scratch.


## Tools used
- **Numbers** (pivot tables, initial exploration)
- **DB Browser for SQLite** (SQL validation)
- **Python / Pandas / Matplotlib / Jupyter Notebook** (reproducing analysis, data visualisation, and packaging outputs)

## About

Background in NHS operations across England, Wales and Scotland — this analysis was done to combine that domain knowledge with data analysis skills, and to flag trusts/specialties that may need urgent investigation.
