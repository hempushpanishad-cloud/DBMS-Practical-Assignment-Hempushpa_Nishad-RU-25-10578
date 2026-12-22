#!/bin/sh
for f in Unit_[1-4]/*.sql Unit_5/Unit_5_Q5_2.sql; do
  out="$(dirname $f)/outputs/$(basename $f .sql).txt"
  psql -d dbms_practical -a -f "$f" > "$out" 2>&1
done
(cd Unit_5 && sh backup_restore.sh)
