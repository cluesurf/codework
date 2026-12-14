@echo off
setlocal enabledelayedexpansion
set /a total=0
for %%w in (ant bear cat) do call :addLen %%w
echo !total!
exit /b 0

:addLen
set "s=%~1"
set /a len=0
:lenLoop
if defined s (set "s=!s:~1!" & set /a len+=1 & goto :lenLoop)
set /a total+=len
goto :eof
