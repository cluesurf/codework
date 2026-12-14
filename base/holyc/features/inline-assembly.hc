asm {
_ADD_ASM::
  PUSH RBP
  MOV  RBP, RSP
  MOV  RAX, I64 16[RBP]
  ADD  RAX, I64 24[RBP]
  POP  RBP
  RET1 16
}
_extern _ADD_ASM U64 AddAsm(U64 a, U64 b);

"%d\n", AddAsm(17, 25);
