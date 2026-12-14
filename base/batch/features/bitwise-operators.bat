@echo off
set /a maskA=12
set /a maskB=10
set /a "resAnd=maskA & maskB"
set /a "resOr=maskA | maskB"
set /a "resXor=maskA ^ maskB"
set /a "resNot=(~maskA) & 15"
echo %resAnd% %resOr% %resXor% %resNot%
