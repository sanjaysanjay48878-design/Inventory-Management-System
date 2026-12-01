@echo off
setlocal
cd /d "%~dp0"
if not exist out mkdir out
"C:\Program Files\Java\jdk-26.0.1\bin\javac" -cp "lib\gson-2.11.0.jar;lib\slf4j-api-2.0.16.jar;lib\sqlite-jdbc-3.46.0.0.jar" -d out src\main\java\com\inventory\*.java src\main\java\com\inventory\controller\*.java src\main\java\com\inventory\dao\*.java src\main\java\com\inventory\model\*.java src\main\java\com\inventory\service\*.java src\main\java\com\inventory\util\*.java
if errorlevel 1 (
  echo Build failed.
  exit /b 1
)
echo Build successful.
