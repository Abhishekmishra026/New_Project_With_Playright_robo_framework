@echo off
setlocal
set ROBOT_OPTIONS=--outputdir reports --listener allure_robotframework;python -m allure_robotframework
if exist .venv\Scripts\python.exe (
    .venv\Scripts\python.exe -m robot %ROBOT_OPTIONS% %*
) else (
    python -m robot %ROBOT_OPTIONS% %*
)
endlocal
