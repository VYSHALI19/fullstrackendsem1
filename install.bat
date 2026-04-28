@echo off
REM Quick Start Script for Student Management System

echo.
echo ====================================
echo Student Management System - Quick Start
echo ====================================
echo.

REM Check if we're in the right directory
if not exist "backend" (
    echo Error: backend folder not found!
    echo Please run this script from the project root.
    pause
    exit /b 1
)

echo.
echo ====================================
echo Prerequisites Check
echo ====================================
echo.

REM Check Node.js
node --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Error: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js is installed

REM Check npm
npm --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Error: npm is not installed!
    pause
    exit /b 1
)

echo ✅ npm is installed

echo.
echo ====================================
echo Installation
echo ====================================
echo.

echo Installing backend dependencies...
cd backend
call npm install

echo.
echo Installing frontend dependencies...
cd ..\frontend
call npm install

cd ..

echo.
echo ====================================
echo Setup Complete!
echo ====================================
echo.

echo To run the application:
echo.
echo 1. Open TWO terminals/command prompts
echo.
echo Terminal 1 (Backend):
echo   cd backend
echo   node server.js
echo.
echo Terminal 2 (Frontend):
echo   cd frontend
echo   npm run dev
echo.
echo Then open: http://localhost:3000
echo.
echo Database Setup:
echo   1. Open MySQL and run the commands in FULL_STACK_GUIDE.md
echo   2. Create database: CREATE DATABASE student_db;
echo   3. Create table: See FULL_STACK_GUIDE.md
echo.

pause