@echo off
setlocal enabledelayedexpansion
set /a total=0
for /l %%i in (1,1,5) do (
  set /a sq=%%i * %%i
  set /a total+=sq
)
echo !total!
