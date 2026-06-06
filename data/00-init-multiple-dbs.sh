#!/bin/bash
set -e
set -u

function create_and_restore_database() {
    local file=$1
    local database=$(basename "$file" .sql)
    
    echo "  Creating database '$database'..."
    psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" <<-EOSQL
        CREATE DATABASE "$database";
EOSQL

    echo "  Restoring '$database' using pg_restore..."
    # pg_restore is used for custom/binary formats
    pg_restore -v --no-owner --no-privileges --username "$POSTGRES_USER" --dbname "$database" "$file"
}

# Loop through all .sql files in the folder
for f in /docker-entrypoint-initdb.d/*.sql; do
    create_and_restore_database "$f"
done