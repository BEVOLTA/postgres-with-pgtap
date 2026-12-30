ARG POSTGRES_VERSION="17-bookworm"
FROM postgres:${POSTGRES_VERSION}

# PG_MAJOR comes from the official image and keeps the extension matched to the server.
RUN set -eux; \
    apt-get update; \
    apt-get install --no-install-recommends -y \
      "postgresql-${PG_MAJOR}-pgtap" libtap-parser-sourcehandler-pgtap-perl; \
    rm -rf /var/lib/apt/lists/*

COPY init-pgtap-extension.sql /usr/local/share/init-pgtap-extension.sql
COPY init-pgtap-extension.sh /docker-entrypoint-initdb.d/
