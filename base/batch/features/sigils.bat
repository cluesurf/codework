@echo off
setlocal enabledelayedexpansion
set /a count=2
set /a scores[0]=10
set /a scores[1]=20
set /a meta.active=1
set /a length=0
for %%i in (0 1) do if defined scores[%%i] set /a length+=1
set /a total=%count% + !length!
echo %total%
