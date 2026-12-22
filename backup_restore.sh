#!/bin/sh
# Run from the Unit_5 folder. Recreates shop_db and shop_restore.
set -e
dropdb --if-exists shop_db; dropdb --if-exists shop_restore
createdb shop_db
psql -v ON_ERROR_STOP=1 -d shop_db -f Unit_5_Q5_3.sql
psql -d shop_db -f verify.sql > outputs/before.txt
pg_dump -Fc -f outputs/shop.dump shop_db
createdb shop_restore
pg_restore -d shop_restore outputs/shop.dump
psql -d shop_restore -f verify.sql > outputs/after.txt
diff outputs/before.txt outputs/after.txt && echo "Restore verified: outputs match" | tee outputs/result.txt
