# postgres-with-pgtap

A PostgreSQL Debian Bookworm Docker image with pgTAP and `pg_prove` installed. It installs the PostgreSQL-major-specific pgTAP package, like VOLTA's test database image. The package versions are selected by apt at build time; pin an image digest for reproducible tests.

PostgreSQL 17 is the default. Releases also provide PostgreSQL 14 and 18 variants on Docker Hub and GHCR. For a release `vX.Y.Z`, the GHCR tags are `X.Y.Z` (PostgreSQL 17), `X.Y.Z-pg14` and `X.Y.Z-pg18`. Docker Hub publishes the same versioned suffixes.

The pgTAP extension is created in the default database when a new data directory is initialized. Set `PGTAP_AUTO_CREATE=false` to skip this step, for example when a test creates the extension itself in databases cloned from a template. This setting only applies during initial database creation; it does not change an existing data directory.

**Upgrade notice:** unsuffixed tags before 2.0.0 used PostgreSQL 14. PostgreSQL major upgrades require a data migration; use the PostgreSQL 14 variant for existing data until it has been upgraded. The switch from Alpine to Debian also changes the image environment; test existing integrations before upgrading.

For a local build, run `docker build -t postgres-with-pgtap .`. Select another version with `docker build --build-arg POSTGRES_VERSION=18-bookworm -t postgres-with-pgtap:pg18 .`.
