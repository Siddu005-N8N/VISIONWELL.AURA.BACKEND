@echo off
echo Executing daily solved questions migration...
echo.

set PGPASSWORD=AVNS_lAGKbCLSfxjuFjBFRGS

psql -h pg-1c12bd72-prudhvi.b.aivencloud.com -p 25954 -U avnadmin -d defaultdb -f migrations/create_daily_solved_questions.sql

echo.
echo Migration completed!
pause
