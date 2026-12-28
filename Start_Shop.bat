@echo off
cd /d "%~dp0"
title Monster High Shop

if not exist "server.py" (
  echo server.py was not found in this folder.
  echo Unzip the whole folder first ^(right-click the zip, Extract All^),
  echo then double-click Start_Shop.bat inside the unzipped folder.
  goto end
)

set "PY="
set "PYARG="
py -3 --version >nul 2>nul && (set "PY=py" & set "PYARG=-3")
if not defined PY python --version >nul 2>nul && set "PY=python"
if not defined PY python3 --version >nul 2>nul && set "PY=python3"

rem Python is installed but not on PATH: look in the usual install folders
if not defined PY for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do if exist "%%D\python.exe" set "PY=%%D\python.exe"
if not defined PY for /d %%D in ("%ProgramFiles%\Python3*") do if exist "%%D\python.exe" set "PY=%%D\python.exe"
if not defined PY for /d %%D in ("C:\Python3*") do if exist "%%D\python.exe" set "PY=%%D\python.exe"
if not defined PY if exist "%USERPROFILE%\anaconda3\python.exe" set "PY=%USERPROFILE%\anaconda3\python.exe"
if not defined PY if exist "%USERPROFILE%\miniconda3\python.exe" set "PY=%USERPROFILE%\miniconda3\python.exe"

if not defined PY (
  echo Python was not found on this computer.
  echo Install Python 3.9 or newer from https://www.python.org/downloads/
  echo and tick "Add python.exe to PATH" during the installation.
  goto end
)

"%PY%" %PYARG% -c "import sys; sys.exit(0 if sys.version_info >= (3, 9) else 1)"
if errorlevel 1 (
  echo This Python is too old. The shop needs Python 3.9 or newer:
  "%PY%" %PYARG% --version
  goto end
)

echo Starting the shop with:
"%PY%" %PYARG% --version
echo.
"%PY%" %PYARG% server.py

:end
echo.
pause
