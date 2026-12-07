@echo off
setlocal
cd /d "%~dp0" || exit /b 1
if not exist ".venv\Scripts\python.exe" (
    py -3.11 -m venv .venv || goto failed
)
".venv\Scripts\python.exe" -m pip --disable-pip-version-check install -r requirements.txt || goto failed
set "PATH=%CD%\.venv\Scripts;%PATH%"
set "JUPYTER_CONFIG_DIR=%CD%\.jupyter"
".venv\Scripts\python.exe" -m jupyterlab --custom-css
if errorlevel 1 goto failed
exit /b 0

:failed
echo Check the message above. This launcher requires Python 3.11 and the Windows py launcher.
pause
exit /b 1
