@echo off
title CRYPTPIX - Image Steganography
cd /d "%~dp0"

where py >nul 2>nul
if errorlevel 1 (
  echo Python was not found. Install Python 3.10 or newer from https://www.python.org/downloads/
  echo During installation, tick "Add Python to PATH".
  pause
  exit /b 1
)

if not exist "venv\Scripts\python.exe" (
  echo Creating Python environment...
  py -m venv venv
)

echo Installing required packages...
venv\Scripts\python.exe -m pip install --upgrade pip
venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 (
  echo Package installation failed. Check your internet connection and try again.
  pause
  exit /b 1
)

if not exist ".env" copy ".env.example" ".env" >nul

echo.
echo CRYPTPIX is starting.
echo Keep this window open while using the website.
echo Open http://127.0.0.1:5000 in your browser.
start "" http://127.0.0.1:5000
venv\Scripts\python.exe app.py
pause
