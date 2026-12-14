@echo off
REM cmd.exe set /a arithmetic operates on signed 32-bit integers (4 bytes)
set /a small=127
set /a port=65535
set "counter=1000000000000"
echo small=%small% (1 byte) port=%port% (2 bytes) counter=%counter% (8 bytes)
