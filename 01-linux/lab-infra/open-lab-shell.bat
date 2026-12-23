@echo off
REM Opens an interactive shell in the linux-lab container.
REM Start Docker Desktop first (whale icon in the system tray).
docker start linux-lab >nul 2>&1
docker exec -it linux-lab bash
if errorlevel 1 pause