# 🎄 Advent of Data

**14 Days of Real-World Data Engineering Challenges with dbt + DuckDB**

This repository contains my solutions to [DataRecce's Advent of Data](https://github.com/DataRecce/advent-of-data), which are located in the [models](https://github.com/shermanto24/advent-of-data-2026/tree/main/models) folder. The original solutions can be found in the [solutions](https://github.com/shermanto24/advent-of-data-2026/tree/main/solutions) folder.

## Quick Start

```bash
# Setup
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt

# Verify
dbt debug

# Start Day 1
cat docs/day01.md
dbt seed --select day01
# Build your solution in models/day01_schema_chaos/
dbt run --select day01
dbt test --select day01
```

## The Challenges

| Day | Challenge | Difficulty | Topic |
|-----|-----------|------------|-------|
| 1 | Schema Chaos | ⭐ | JSON parsing, mixed formats |
| 2 | Duplicate Detective | ⭐ | Deduplication, window functions |
| 3 | Late Arrivals | ⭐⭐ | Late-arriving data, date math |
| 4 | NULL Nightmare | ⭐⭐ | NULL handling, data cleaning |
| 5 | SCD Surprise | ⭐⭐⭐ | Slowly changing dimensions |
| 6 | Testing Triumph | ⭐⭐ | dbt tests, data quality |
| 7 | Incremental Intro | ⭐⭐⭐ | Incremental models |
| 8 | Fan-out Fiasco | ⭐⭐ | Join explosions, grain |
| 9 | Timezone Terror | ⭐⭐⭐ | Timezone conversions |
| 10 | Source Freshness | ⭐⭐ | Freshness tests, monitoring |
| 11 | Data Contracts | ⭐⭐⭐ | Schema enforcement |
| 12 | Metrics Mayhem | ⭐⭐⭐ | Metrics layer, semantic models |
| 13 | Refactoring Rage | ⭐⭐ | Safe refactoring, impact analysis |
| 14 | The Great Migration | ⭐⭐⭐⭐ | Full pipeline migration |

## Project Structure

```
advent-of-data/
├── docs/           # Challenge descriptions
├── seeds/          # Raw data for each day
├── models/         # My solutions
├── solutions/      # Reference solutions
├── tests/          # Custom tests
└── macros/         # Reusable SQL
```

## Why dbt + DuckDB?

- **Zero infrastructure** — Runs locally, no cloud needed
- **Real skills** — Same patterns used in production
- **Fast** — DuckDB is blazingly fast for development

---

🎄 Happy data engineering!
