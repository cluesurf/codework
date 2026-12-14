.globl clampPositive
clampPositive:
    lghi %r0, 0
    ltgr %r2, %r2        # Set condition code from %r2
    locgrle %r2, %r0     # Predicated load: %r2 = 0 if %r2 <= 0 (zero branches)
    br %r14
