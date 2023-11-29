#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail
if [[ "${TRACE-0}" == "1" ]]; then
    set -o xtrace
fi

function usage() {
    printf "Extracts the database schema from E2PN SQLite database.\\n"
    echo "Usage: $0 [-h] [-b] [-f dbname] [-o outputfile]
  Where
      -h : print this help and exit
      -b : backup the previous schema (add a date 'YYMMDD-HHMM' suffix)
      -f dbname : SQLite database filename - Default is 'e2pn.db'
      -o filename : the output file - Default is 'schema.sql'

If this script can be used to build a new database,
there is no data embedded with it.

The file creation date is added at top of the schema.
"
exit
}

# Default names
SCHEMA_FILE='schema.sql'
DATABASE_NAME='e2pn.db'

unset BACKUP

while getopts 'bo:f:h' c; do
  case $c in
    b) BACKUP=true ;;
    o) SCHEMA_FILE=$OPTARG ;;
    f) DATABASE_NAME=$OPTARG ;;
    *) usage ;;
  esac
done


cd "$(dirname "$0")"

function manage_previous_file() {
  echo "Manage the last previous file."
  if [ -f "${SCHEMA_FILE}" ]; then
    if [ $BACKUP ]; then
      mv "${SCHEMA_FILE}" "${SCHEMA_FILE}-$(date "+%y%m%d-%H%M")"
    else
      rm -f "${SCHEMA_FILE}"
    fi
  fi
}

function build_header() {
  echo "Build the header schema file."
  cat >> "$SCHEMA_FILE" <<END
-- E2PN database schema on $(date)
--
-- File got with hereafter commands:
-- 
-- echo "PRAGMA foreign_keys=OFF;\nBEGIN TRANSACTION;" \\
--    >> ${SCHEMA_FILE}
-- sqlite3 $DATABASE_NAME .schema | \\
--    sed -e '/^CREATE TABLE/{x;p;x;}' \\
--        -e '/^CREATE VIEW/{x;p;x;}' \\
--    >> ${SCHEMA_FILE}
-- echo "\nCOMMIT;" \\
--    >> ${SCHEMA_FILE}
-- 
PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
END
}

function extract_schema_from_db() {
  echo "Extract the schema from database."
  sqlite3 "$DATABASE_NAME" .schema | \
    sed -e '/^CREATE TABLE/{x;p;x;}' \
        -e '/^CREATE VIEW/{x;p;x;}' >> "${SCHEMA_FILE}"
}

function build_footer() {
  echo "Build the footer schema file."
  printf "\nCOMMIT;" >> "${SCHEMA_FILE}"
}


function main() {
  echo "Main stuff"
  manage_previous_file
  build_header
  extract_schema_from_db
  build_footer
}

main "$@"
