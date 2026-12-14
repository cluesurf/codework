@echo off
setlocal enabledelayedexpansion
echo  ada lovelace  | call :trim | call :capitalize
exit /b 0

:trim
set /p line=
for /f "tokens=*" %%a in ("!line!") do echo %%a
goto :eof

:capitalize
set /p text=
set "out="
for %%w in (!text!) do (
  set "word=%%w"
  for %%c in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if /i "!word:~0,1!"=="%%c" set "word=%%c!word:~1!"
  )
  if defined out (set "out=!out! !word!") else (set "out=!word!")
)
echo !out!
goto :eof
