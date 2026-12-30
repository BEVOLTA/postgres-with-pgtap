# postgres-with-pgtap

A PostgreSQL Alpine Docker image with pgTAP and `pg_prove` installed. The extension is created in the default database when a new data directory is initialized.

PostgreSQL 17 is the default. Releases also provide PostgreSQL 14 and 18 variants on Docker Hub and GHCR. For a release `vX.Y.Z`, the GHCR tags are `X.Y.Z` (PostgreSQL 17), `X.Y.Z-pg14` and `X.Y.Z-pg18`. Docker Hub publishes the same versioned suffixes.

**Upgrade notice:** unsuffixed tags previously used PostgreSQL 14. PostgreSQL major upgrades require a data migration; use the PostgreSQL 14 variant for existing data until it has been upgraded.

For a local build, run `docker build -t postgres-with-pgtap .`. Select another version with `docker build --build-arg POSTGRES_VERSION=18-alpine -t postgres-with-pgtap:pg18 .`.
