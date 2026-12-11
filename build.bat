@echo off
cd /d "%~dp0"
if not exist out mkdir out
javac --release 17 -cp lib\hsqldb.jar -d out src\bitsbid\*.java
if errorlevel 1 exit /b 1
jar cfm BITSBid.jar manifest.mf -C out bitsbid
