@echo off
title Student Marks Management System - localhost:8080
cd /d "C:\Users\asmit singh\Desktop\Project_1"

echo ============================================
echo   Student Marks Management System
echo   Starting on http://localhost:8080
echo ============================================
echo.

:: Check Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java JDK not found! Please install Java 17+ and add it to PATH.
    echo         Download: https://adoptium.net/
    pause
    exit /b 1
)
echo [OK] Java found:
java -version 2>&1 | findstr /i "version"
echo.

:: Start MySQL service if not running
echo [INFO] Checking MySQL service...
set "MYSQL_BIN="
:: Try common MySQL installation paths
for %%v in ("C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" "C:\Program Files\MySQL\MySQL Server 9.0\bin\mysql.exe" "C:\ProgramData\chocolatey\bin\mysql.exe") do (
    if exist %%v (
        set "MYSQL_BIN=%%~v"
        goto :mysql_found
    )
)
:: Also check if mysql is in PATH
where mysql >nul 2>&1
if %errorlevel% equ 0 (
    set "MYSQL_BIN=mysql"
    goto :mysql_found
)
echo [WARN] MySQL client not found.
echo        Please ensure MySQL 8.0+ is installed and running on localhost:3306.
echo        You can start MySQL manually or install it from: https://dev.mysql.com/downloads/mysql/
goto :mysql_done

:mysql_found
echo [OK] Found MySQL at: %MYSQL_BIN%
:: Try common MySQL service names
for %%s in (MySQL84 MySQL80 MySQL90 MySQL) do (
    sc query %%s >nul 2>&1
    if %errorlevel% equ 0 (
        for /f "tokens=3 delims=: " %%a in ('sc query %%s ^| findstr "STATE"') do (
            if "%%a" neq "RUNNING" (
                echo [INFO] Starting MySQL service (%%s^)...
                net start %%s
            ) else (
                echo [OK] MySQL is already running (%%s^).
            )
        )
        goto :mysql_done
    )
)
echo [WARN] MySQL service not found. Ensure MySQL is running on localhost:3306.

:mysql_done
echo.

:: Create database if it doesn't exist
echo [INFO] Setting up database...
if defined MYSQL_BIN (
    "%MYSQL_BIN%" -u root -e "CREATE DATABASE IF NOT EXISTS student_marks CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul
    if %errorlevel% equ 0 (
        echo [OK] Database 'student_marks' is ready.
    ) else (
        echo [WARN] Could not connect to MySQL. Ensure MySQL is running with root user (no password^).
        echo        If your MySQL root user has a password, update DBPool.java with your credentials.
    )
) else (
    echo [WARN] Skipping database setup - MySQL client not found.
)
echo.

:: Kill any existing Tomcat processes that may lock files
echo [INFO] Stopping any previous Tomcat instances...
taskkill /f /im java.exe >nul 2>&1
timeout /t 2 /nobreak >nul

:: Build the project
echo [INFO] Building project with Maven...
"C:\Users\asmit singh\Desktop\Project_1\maven\apache-maven-3.9.6\bin\mvn.cmd" clean package -q -DskipTests 2>nul
if %errorlevel% neq 0 (
    echo [INFO] Clean failed (previous instance may be running), rebuilding...
    "C:\Users\asmit singh\Desktop\Project_1\maven\apache-maven-3.9.6\bin\mvn.cmd" package -q -DskipTests
)
if %errorlevel% neq 0 (
    echo [ERROR] Build failed! Check the output above for errors.
    pause
    exit /b 1
)
echo [OK] Build successful.
echo.

:: Run with Cargo (Tomcat)
echo [INFO] Starting Tomcat on http://localhost:8080 ...
echo [INFO] The application will create tables and demo data on first login.
echo [INFO] Press Ctrl+C to stop the server.
echo.
"C:\Users\asmit singh\Desktop\Project_1\maven\apache-maven-3.9.6\bin\mvn.cmd" cargo:run
