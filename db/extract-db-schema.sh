#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail
if [[ "${TRACE-0}" == "1" ]]; then
    set -o xtrace
fi

if [[ "${1-}" =~ ^-*h(elp)?$ ]]; then
    echo 'Usage: ./extract-db-schema.sh

This bash script extracts the database schema from E2PN SQLite database.

If it can used to build a new database, there is not data with it.

'
    exit
fi

SCHEMA_FILE='schema.sql'

cd "$(dirname "$0")"

remove_previous_file() {
  echo "Remove the last previous file."
  if [ -f "${SCHEMA_FILE}" ]; then
    rm -f "${SCHEMA_FILE}"
  fi
}

build_header() {
  echo "Build the header schema file."
  cat >> schema.sql <<END
-- E2PN database schema on $(date)
--
-- File got with hereafter commands:
-- 
-- echo "PRAGMA foreign_keys=OFF;\nBEGIN TRANSACTION;" \\
--    >> schema.sql
-- sqlite3 e2pn.db .schema | \\
--    sed -e '/^CREATE TABLE/{x;p;x;}' \\
--        -e '/^CREATE VIEW/{x;p;x;}' \\
--    >> schema.sql
-- echo "\nCOMMIT;" \\
--    >> schema.sql
-- 
PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
END
}

extract_schema_from_db() {
  echo "Extract the schema from database."
  sqlite3 e2pn.db .schema | \
    sed -e '/^CREATE TABLE/{x;p;x;}' \
        -e '/^CREATE VIEW/{x;p;x;}' >> "${SCHEMA_FILE}"
}

build_footer() {
  echo "Build the footer schema file."
  printf "\nCOMMIT;" >> "${SCHEMA_FILE}"
}


main() {
  echo "Main stuff"
  remove_previous_file
  build_header
  extract_schema_from_db
  build_footer
}

main "$@"
