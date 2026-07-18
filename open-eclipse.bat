@echo off
title Opening Eclipse with Student Marks System...
echo ============================================
echo   Opening Eclipse IDE
echo   Project: Student Marks Management System
echo ============================================
echo.

:: Launch Eclipse with workspace
start "" "C:\Users\asmit singh\eclipse\jee-2024-09\eclipse\eclipse.exe" -data "C:\Users\asmit singh\eclipse-workspace"

echo Eclipse is opening...
echo.
echo ============================================
echo   QUICK IMPORT STEPS (30 seconds):
echo ============================================
echo.
echo   1. Wait for Eclipse to load
echo   2. File ^> Import
echo   3. Expand "Maven" ^> select "Existing Maven Projects"
echo   4. Click "Next"
echo   5. Click "Browse" next to "Root Directory"
echo   6. Select: C:\Users\asmit singh\Desktop\Project_1
echo   7. Click "OK" ^> then "Finish"
echo   8. Wait for build to complete
echo   9. Right-click project ^> Run As ^> Run on Server
echo  10. Select Tomcat ^> Click "Finish"
echo.
echo   DONE! Opens at http://localhost:8080
echo ============================================
echo.
pause
