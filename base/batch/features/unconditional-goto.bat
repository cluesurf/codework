@echo off
call :process 1 0
exit /b 0

:process
set "status=ok"
if not "%~1"=="1" (set "status=failed" & goto :cleanup)
if not "%~2"=="1" (set "status=failed" & goto :cleanup)
set "status=done"
:cleanup
echo cleanup status=%status%
goto :eof
