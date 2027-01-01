# DBT Tutorial

A practical dbt project for learning how to transform, test, document, and manage analytics data using SQL and dbt (data build tool).

## Overview

This repository contains dbt models, tests, and project configuration used to organize and execute analytics transformations. dbt helps keep SQL-based data pipelines modular, reusable, documented, and production-ready.

## Prerequisites

- Python 3.8 or later
- dbt Core and a compatible database adapter
- Access to a supported data warehouse
- A configured dbt profile

## Setup

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd "DBT TUT"
   ```

2. Create and activate a virtual environment:

   ```bash
   python -m venv venv
   source venv/bin/activate
   ```

3. Install dbt and the adapter required by your warehouse:

   ```bash
   pip install dbt-core dbt-<adapter>
   ```

4. Configure a connection profile at `~/.dbt/profiles.yml`:

   ```yaml
   dbt_project:
     target: dev
     outputs:
       dev:
         type: <warehouse-type>
         host: <host>
         user: <username>
         password: <password>
         port: <port>
         dbname: <database>
         schema: <schema>
         threads: 4
   ```

   Replace the profile name, connection fields, and adapter values with those for your warehouse.

## Project Structure

```text
.
├── analyses/       # Ad hoc analytical queries
├── macros/         # Reusable Jinja macros
├── models/         # dbt source, staging, and transformation models
├── seeds/          # CSV files loaded into the warehouse
├── snapshots/      # Slowly changing dimension snapshots
├── tests/          # Custom data tests
├── dbt_project.yml # Project configuration
└── packages.yml    # External dbt packages
```

## Usage

Verify the connection:

```bash
dbt debug
```

Load seed data:

```bash
dbt seed
```

Build models and run tests:

```bash
dbt build
```

Run models:

```bash
dbt run
```

Run data quality tests:

```bash
dbt test
```

Compile SQL without executing it:

```bash
dbt compile
```

Generate and serve project documentation:

```bash
dbt docs generate
dbt docs serve
```

## Development Workflow

1. Create or update a model inside `models/`.
2. Add source definitions and schema tests where appropriate.
3. Use `ref()` and `source()` instead of hard-coded table names.
4. Build a focused dependency set with `dbt build --select <model-name>`.
5. Inspect compiled SQL before promoting changes.
6. Run the complete project and test suite before merging.

## Testing

dbt tests verify conditions in transformed data, such as uniqueness, nullability, relationships, and accepted values. Add custom SQL tests to `tests/` when project-specific validation is required.

```bash
dbt test --select +<model-name>
```

## Contributing

- Use descriptive model and column names.
- Keep staging models close to one source table.
- Use documentation blocks and schema YAML for important fields.
- Avoid selecting across all models unless the full build is intentional.
- Follow the existing naming and folder conventions.

## Resources

- [dbt Documentation](https://docs.getdbt.com)
- [dbt Community](https://www.getdbt.com/community)
- [Jinja Documentation](https://jinja.palletsprojects.com)
