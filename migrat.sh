#!/bin/bash
# =========================================
# migrate.sh
# Full dump -> import + CSV export (INSCRIPTION)
# =========================================

# ---- Config (change these if needed)
DB_SRC="universite_dev"
DB_DST="universite_prod"
SQL_EXPORT_FILE="export_univ.sql"
CSV_EXPORT_FILE="/tmp/export_inscriptions.csv"

MYSQL_USER="root"
MYSQL_HOST="localhost"

# Password from env var (changed variable name)
# Usage: export MYSQL_SECRET='your_password'
if [ -z "$MYSQL_SECRET" ]; then
  echo "ERROR: MYSQL_SECRET is not set."
  echo "Run: export MYSQL_SECRET='your_password'"
  exit 1
fi

echo "1) Dumping $DB_SRC to $SQL_EXPORT_FILE ..."
mysqldump -u "$MYSQL_USER" -h "$MYSQL_HOST" -p"$MYSQL_SECRET" \
  --routines --triggers --events \
  --single-transaction \
  "$DB_SRC" > "$SQL_EXPORT_FILE"

if [ $? -ne 0 ]; then
  echo "ERROR: mysqldump failed."
  exit 1
fi

echo "2) Importing into $DB_DST ..."
mysql -u "$MYSQL_USER" -h "$MYSQL_HOST" -p"$MYSQL_SECRET" \
  "$DB_DST" < "$SQL_EXPORT_FILE"

if [ $? -ne 0 ]; then
  echo "ERROR: import failed."
  exit 1
fi

echo "3) Exporting INSCRIPTION to CSV ($CSV_EXPORT_FILE) ..."
# Note: SELECT ... INTO OUTFILE requires secure_file_priv permissions.
# We try the standard folder if available, otherwise fallback to /tmp
mysql -u "$MYSQL_USER" -h "$MYSQL_HOST" -p"$MYSQL_SECRET" -e "
SELECT *
INTO OUTFILE '$CSV_EXPORT_FILE'
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '\"'
LINES TERMINATED BY '\n'
FROM ${DB_SRC}.INSCRIPTION;
"

if [ $? -ne 0 ]; then
  echo "WARNING: CSV export failed (likely secure_file_priv restriction)."
  echo "Tip: check MySQL variable: SHOW VARIABLES LIKE 'secure_file_priv';"
  echo "Then set CSV_EXPORT_FILE to that allowed directory."
else
  echo "CSV export OK: $CSV_EXPORT_FILE"
fi

echo "Migration completed: $DB_SRC -> $DB_DST"
echo "SQL export: $SQL_EXPORT_FILE"

this a new version
