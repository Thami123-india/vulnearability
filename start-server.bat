@echo off
REM ZeroThreat HTTP Server Startup Script for Windows
REM This batch file starts a Python HTTP server

echo ========================================
echo  ZeroThreat Web Server Startup
echo ========================================
echo.

REM Check if Python is installed
python --version > nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation
    pause
    exit /b 1
)

echo ✓ Python found
echo.

REM Start the server
echo Starting ZeroThreat server...
echo Press Ctrl+C to stop
echo.
echo Access at: http://localhost:8000
echo.

python server.py

pause
