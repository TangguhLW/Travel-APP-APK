@echo off
echo ========================================
echo   Banten Travel - Setup Database
echo ========================================
echo.

echo This script will help you setup the MySQL database.
echo.
echo Prerequisites:
echo - MySQL Server must be installed and running
echo - You need MySQL root password
echo.
pause

echo.
echo Please enter your MySQL root password when prompted.
echo.

mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS banten_travel; USE banten_travel; SOURCE database/schema.sql;"

if errorlevel 1 (
    echo.
    echo ERROR: Failed to setup database!
    echo.
    echo Please check:
    echo 1. MySQL is installed and running
    echo 2. You entered the correct password
    echo 3. File database/schema.sql exists
    echo.
    echo Alternative: Import manually using MySQL Workbench or phpMyAdmin
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Database Setup Complete!
echo ========================================
echo.
echo Database: banten_travel
echo Tables created: 8 tables
echo Sample data: Inserted
echo.
echo You can now start the backend server.
echo.

pause
