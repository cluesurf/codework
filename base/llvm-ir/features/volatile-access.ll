; Volatile loads and stores are preserved verbatim in emitted machine code
define i32 @pollStatus(ptr %statusRegister) {
entry:
  store volatile i32 1, ptr %statusRegister, align 4
  store volatile i32 2, ptr %statusRegister, align 4
  %first = load volatile i32, ptr %statusRegister, align 4
  %second = load volatile i32, ptr %statusRegister, align 4
  %combined = add i32 %first, %second
  ret i32 %combined
}
