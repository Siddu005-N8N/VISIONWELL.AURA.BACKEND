@echo off
echo ====================================
echo Daily Coding Tracker Migration
echo ====================================
echo.

echo Creating daily_coding_tracker table...
echo Using Aiven PostgreSQL database...

psql "postgres://avnadmin:AVNS_p-REnCV4olC5PFh8srd@pg-1c12bd72-prudhvi.b.aivencloud.com:25954/defaultdb" -f migrations/create_daily_coding_tracker.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ Daily tracking migration completed successfully!
    echo.
    echo New table created: daily_coding_tracker
    echo New view created: daily_coding_progress_view
    echo New API endpoints available at: /api/daily-tracking
    echo.
) else (
    echo.
    echo ❌ Migration failed! Please check the error messages above.
    echo.
)

pause
