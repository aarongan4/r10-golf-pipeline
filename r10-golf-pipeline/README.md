# R10 Golf Data Pipeline

An automated data pipeline for Garmin Approach R10 range sessions: ingest session exports, validate and load them into PostgreSQL, model them into a star schema, and serve dashboards (and later an AI assistant).

> **Status:** In progress. See the roadmap below.

## Architecture (planned)
Garmin Golf app export (CSV) -> Google Drive inbox -> Airflow DAG -> S3 raw -> validation and quarantine -> PostgreSQL -> transformations -> dashboard / assistant

*(Add an architecture diagram in `docs/` when Phase 3 is done.)*

## Tech stack
Python, Apache Airflow, PostgreSQL, AWS S3, Docker, GitHub Actions. Add dbt, EC2, and the AI layer as you complete them.

## Roadmap
- [ ] Phase 0: Setup and data discovery
- [ ] Phase 1: Ingestion (Drive to S3)
- [ ] Phase 2: Validation and loading
- [ ] Phase 3: Modeling and dashboard
- [ ] Phase 4: Reliability and deployment
- [ ] Phase 5: AI layer
- [ ] Phase 6: Documentation and polish

## Getting started
```bash
cp .env.example .env      # fill in values
docker compose up -d      # starts PostgreSQL
```

## Data and privacy
Personal exports are not committed. `data/sample/` holds only anonymized samples.

## Known data quirks
Document the issues you find in the Garmin CSV exports (and how the pipeline handles them) here.

## Results
Add real numbers here as you measure them (files processed, rejection rate, test coverage, evaluation accuracy).
