@echo off
setlocal enabledelayedexpansion
set /a counts[0]=10 & set /a counts[1]=20
set /a callCounter=0
call :bumpSlot
echo !counts[1]! calls=!callCounter!
exit /b 0

:getIndex
set /a callCounter+=1
set /a idx=1
goto :eof

:bumpSlot
call :getIndex
set /a counts[!idx!]+=5
goto :eof
