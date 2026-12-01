@echo off
setlocal
cd /d "%~dp0"
call build.bat
if errorlevel 1 exit /b 1
java -cp "out;lib\gson-2.11.0.jar;lib\slf4j-api-2.0.16.jar;lib\sqlite-jdbc-3.46.0.0.jar" com.inventory.Main
