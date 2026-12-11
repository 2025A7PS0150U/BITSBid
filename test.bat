@echo off
cd /d "%~dp0"
call build.bat
if errorlevel 1 exit /b 1
javac --release 17 -cp "out;lib\hsqldb.jar" -d out tests\ProjectTest.java
if errorlevel 1 exit /b 1
java -cp "out;lib\hsqldb.jar" bitsbid.ProjectTest
pause
