#!/bin/bash
set -e

# Existing users get pgTAP in the initial database; template users may opt out.
if [ "${PGTAP_AUTO_CREATE:-true}" != "false" ]; then
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
    --file /usr/local/share/init-pgtap-extension.sql
fi
