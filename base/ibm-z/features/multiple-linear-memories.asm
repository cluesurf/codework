# IBM Z Access Register mode addresses distinct data spaces via %a2 and %a3
.globl dualAddressSpaces
dualAddressSpaces:
    sacf 512             # Enter Access Register (AR) mode
    lhi %r0, 0
    sar %a2, %r0         # Memory 0 (codeData ALET = 0)
    lhi %r0, 1
    sar %a3, %r0         # Memory 1 (scratchData ALET = 1)
    mvi 0(%r2), 0x11     # Store 0x11 at offset 0 of memory 0
    mvi 0(%r3), 0x22     # Store 0x22 at offset 0 of memory 1
    llgc %r4, 0(%r2)     # Load 0x11 from memory 0
    llgc %r5, 0(%r3)     # Load 0x22 from memory 1
    sacf 0               # Return to primary-space mode
    br %r14
