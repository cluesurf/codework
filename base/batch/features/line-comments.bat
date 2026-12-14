@echo off
call :doubleValue 21
exit /b 0

REM Compute twice the input integer
:doubleValue
set /a result=2 * %~1 & REM multiply input by 2
echo %result%
goto :eof
