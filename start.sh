#!/bin/sh
set -e

echo "start.sh"

export PGRST_DB_URI="${DATABASE_URL%%\?*}"

if [ -n "$ACTIVATE_ANON_ROLE" ]; then
  export PGRST_ANON_ROLE="${PGRST_DB_URI##*/}"
fi

exec /usr/local/bin/postgrest
