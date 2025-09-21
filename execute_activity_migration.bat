@echo off
echo Executing Activity Tracking Migration...

set PGPASSWORD=AVNS_p-REnCV4olC5PFh8srd
psql -h pg-1c12bd72-prudhvi.b.aivencloud.com -p 25954 -U avnadmin -d defaultdb -f migrations/add_activity_tracking_tables.sql

echo Migration completed!
pause
