@echo off
setlocal
cd /d "%~dp0" || goto failed
call "%USERPROFILE%\anaconda3\condabin\conda.bat" activate py2627a
if errorlevel 1 goto failed
set "JUPYTER_CONFIG_DIR=%CD%\.jupyter"
"%CONDA_PREFIX%\python.exe" -m jupyterlab --custom-css %*
if errorlevel 1 goto failed
exit /b 0

:failed
echo Could not start the course in py2627a. See the message above.
pause
exit /b 1
