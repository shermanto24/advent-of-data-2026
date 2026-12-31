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
| 1 | [Schema Chaos](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day01_schema_chaos) | ⭐ | JSON parsing, mixed formats |
| 2 | [Duplicate Detective](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day02_duplicate_detective) | ⭐ | Deduplication, window functions |
| 3 | [Late Arrivals](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day03_late_arrivals) | ⭐⭐ | Late-arriving data, date math |
| 4 | [Null Nightmare](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day04_null_nightmare) | ⭐⭐ | NULL handling, data cleaning |
| 5 | [SCD Surprise](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day05_scd_surprise) | ⭐⭐⭐ | Slowly changing dimensions |
| 6 | [Testing Triumph](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day06_testing_triumph) | ⭐⭐ | dbt tests, data quality |
| 7 | [Incremental Intro](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day07_incremental_intro) | ⭐⭐⭐ | Incremental models |
| 8 | [Fan-out Fiasco](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day08_fanout_fiasco) | ⭐⭐ | Join explosions, grain |
| 9 | [Timezone Terror](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day09_timezone_terror) | ⭐⭐⭐ | Timezone conversions |
| 10 | [Source Freshness](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day10_source_freshness) | ⭐⭐ | Freshness tests, monitoring |
| 11 | [Data Contracts](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day11_data_contracts) | ⭐⭐⭐ | Schema enforcement |
| 12 | [Metrics Mayhem](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day12_metrics_mayhem) | ⭐⭐⭐ | Metrics layer, semantic models |
| 13 | [Refactoring Rage](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day13_refactoring_rage) | ⭐⭐ | Safe refactoring, impact analysis |
| 14 | [The Great Migration](https://github.com/shermanto24/advent-of-data-2026/tree/main/models/day14_the_great_migration) | ⭐⭐⭐⭐ | Full pipeline migration |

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
