@echo off
setlocal enabledelayedexpansion
set /a scale=2
call :withScaleTen 4
call :scaled 4
exit /b 0

:scaled
set /a out=%~1 * !scale!
echo !out!
goto :eof

:withScaleTen
setlocal
set /a scale=10
call :scaled %~1
endlocal
goto :eof
