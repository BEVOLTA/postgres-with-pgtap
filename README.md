# postgres-with-pgtap

A PostgreSQL Alpine Docker image with pgTAP and `pg_prove` installed. The extension is created in the default database when a new data directory is initialized.

PostgreSQL 14 remains the default. Releases also provide PostgreSQL 17 and 18 variants on Docker Hub and GHCR. For a release `vX.Y.Z`, the GHCR tags are `X.Y.Z` (PostgreSQL 14), `X.Y.Z-pg17` and `X.Y.Z-pg18`. Docker Hub publishes the same versioned suffixes; its existing unsuffixed tags continue to use PostgreSQL 14.

For a local build, select the version with `docker build --build-arg POSTGRES_VERSION=17-alpine -t postgres-with-pgtap:pg17 .` (or use `18-alpine`).
