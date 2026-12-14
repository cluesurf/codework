@echo off
setlocal enabledelayedexpansion
set greeting=Hello, "world"
set ^"NL=^

^"
set "greeting=!greeting!!NL!"
echo !greeting!
