#!/bin/sh
# Usage: sh run_all.sh   (asks for the MySQL root password once per file)
# To avoid repeated prompts, save it first with mysql_config_editor and edit MYSQL below.
cd "$(dirname "$0")" || exit 1
MYSQL="${MYSQL:-mysql -u root -p}"
for f in \
  phase2_schema/01_create_database.sql \
  phase2_schema/02_create_tables.sql \
  sql_practice/01_insert_data.sql \
  sql_practice/02_update_delete.sql \
  sql_practice/03_select_and_aggregates.sql \
  sql_practice/04_joins.sql \
  sql_practice/05_subqueries_set_operations.sql \
  sql_practice/06_views.sql \
  sql_practice/07_index.sql \
  sql_practice/08_procedures_triggers_basics.sql \
  sql_practice/09_transactions.sql \
  sql_practice/10_grant_revoke.sql \
  sql_practice/11_normalization_demo.sql \
  sql_practice/12_truncate_drop.sql \
  phase4_stored_programs/00_setup.sql \
  phase4_stored_programs/01_cur_pending_bills.sql \
  phase4_stored_programs/02_cur_salary_revision.sql \
  phase4_stored_programs/03_sp_book_appointment.sql \
  phase4_stored_programs/04_sp_discharge_patient.sql \
  phase4_stored_programs/05_fn_patient_age.sql \
  phase4_stored_programs/06_fn_total_due.sql \
  phase4_stored_programs/07_trg_check_room.sql \
  phase4_stored_programs/08_trg_bill_audit.sql \
  phase3_normalization/01_create_normalized_tables.sql \
  phase3_normalization/02_insert_data.sql \
  phase3_normalization/03_rejoin_view.sql \
  phase3_normalization/04_verify.sql \
; do
  echo "== $f"
  $MYSQL < "$f" || exit 1
done
