@echo off
setlocal enabledelayedexpansion
call :first_even 3 7 8 10
echo !found!
exit /b 0

:first_even
for %%n in (%*) do (
  set /a rem=%%n %% 2
  if !rem! equ 0 (
    set "found=%%n"
    exit /b 0
  )
)
set "found=-1"
exit /b 0
