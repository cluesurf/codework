proc addAsm(a, b: uint64): uint64 =
  when defined(arm64):
    asm """
      "add %0, %1, %2"
      : "=r"(`result`)
      : "r"(`a`), "r"(`b`)
    """
  else:
    asm """
      "mov %1, %0\n\t"
      "add %2, %0"
      : "=&r"(`result`)
      : "r"(`a`), "r"(`b`)
    """

echo addAsm(19'u64, 23'u64)
