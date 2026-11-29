# Automated Job Postings Pipeline (v1) - dbt + DuckDB

This project turns raw job-posting data into tested analytics models with dbt and DuckDB. GitHub Actions automates the build and publishes the resulting warehouse.

![Diagram of the dbt job-postings pipeline](analytics/img/dbt_pipeline.png)

## What I Built

| What | How | Where to look |
| --- | --- | --- |
| dbt pipeline | Cleans job postings and builds monthly and location insight marts | [`analytics/models/`](analytics/models/) |
| Data quality | Adds model descriptions and `unique` / `not_null` tests | [`schema.yml`](analytics/models/schema.yml) |
| Automated builds | Runs `dbt build` on pushes to `main`, weekly, or manually | [GitHub Actions workflow](.github/workflows/dbt_build.yml) |
| DuckDB warehouse | Stores the built analytics tables in a single database file | `data/prod.duckdb` |
| Docs | Docs are generated wth dbt docs generate and published to GitHub Pages | https://superlisaaaaa.github.io/dbt-duckdb-pipeline/|


![Diagram of the dbt dag pipeline](analytics/img/dbt_dag.png)