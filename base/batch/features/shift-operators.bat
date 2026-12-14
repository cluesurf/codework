@echo off
set /a "left=3 << 2"
set /a "arith=-16 >> 2"
set /a "logical=(-16 >> 2) & 0x3FFFFFFF"
echo %left% %arith% %logical%
