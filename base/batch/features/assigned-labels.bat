@echo off
set /a mode=2
if %mode% equ 1 set "target=200"
if %mode% equ 2 set "target=300"
goto :%target%

:200
set "result=mode-one"
goto :done

:300
set "result=mode-two"
:done
echo %result%
