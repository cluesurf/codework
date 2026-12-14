@echo off
setlocal enabledelayedexpansion
set "log="
call :record_sign 5
call :record_sign 0
call :record_sign -3
echo !log!
exit /b 0

:record_sign
if %~1 gtr 0 (
  set "log=!log! pos"
) else if %~1 equ 0 (
  set "log=!log! zero"
) else (
  set "log=!log! neg"
)
goto :eof
