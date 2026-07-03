@echo off
title AcadPlan – Starting…
echo.
echo  Starting AcadPlan local server…
echo  Opening http://localhost:3030 in your browser.
echo.
echo  Keep this window open while using the planner.
echo  Close it when you are done.
echo.

:: Start the server in background and open browser after a short delay
start "" /B npx serve . --listen 3030 --no-clipboard
timeout /t 2 /nobreak >nul
start "" "http://localhost:3030"

:: Keep the window open so the server keeps running
echo  Server is running. Press Ctrl+C or close this window to stop.
echo.
pause >nul
