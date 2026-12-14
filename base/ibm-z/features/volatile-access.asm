# %r2 holds pointer to volatile 32-bit statusRegister
.globl pulseStatusRegister
pulseStatusRegister:
    lhi %r0, 0x1
    st %r0, 0(%r2)       # Volatile write 0x1
    bcr 14, 0            # Serialize store
    lhi %r0, 0x2
    st %r0, 0(%r2)       # Volatile write 0x2
    bcr 14, 0            # Serialize store
    l %r3, 0(%r2)        # First volatile read
    l %r2, 0(%r2)        # Second volatile read
    br %r14
