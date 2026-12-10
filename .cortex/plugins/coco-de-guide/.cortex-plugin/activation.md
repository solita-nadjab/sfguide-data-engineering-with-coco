# coco-de-guide

Project plugin for the dbt data engineering guide (DEMO_DB.TPCH_TRANSFORMED on DEMO_WH, sourced from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1).

It includes:

- **Skills** (`skills/`) — workflows such as creating new dbt models that follow the project conventions in AGENTS.md.
- **Agents** (`agents/`) — subagents the main agent can delegate dbt work to.
- **Hooks** (`hooks/hooks.json`) — commands that run automatically on agent events.

All dbt work uses `dbt build --project-dir dbt/`, references raw tables through `_sources.yml`, and does not use the `cortex` CLI.
