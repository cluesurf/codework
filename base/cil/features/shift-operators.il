.class public auto ansi sealed ShiftOps extends [System.Runtime]System.Object
{
  .method public hidebysig static void Shifts(int32& left, int32& arithRight, uint32& logRight) cil managed
  {
    .maxstack 3
    ldarg.0
    ldc.i4.3
    ldc.i4.2
    shl
    stind.i4
    ldarg.1
    ldc.i4.s -16
    ldc.i4.2
    shr
    stind.i4
    ldarg.2
    ldc.i4.s -16
    ldc.i4.2
    shr.un
    stind.i4
    ret
  }
}
