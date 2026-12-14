.class public auto ansi sealed BitOps extends [System.Runtime]System.Object
{
  .method public hidebysig static void Masks(int32& rAnd, int32& rOr, int32& rXor, int32& rNot) cil managed
  {
    .maxstack 3
    .locals init (int32 maskA, int32 maskB)
    ldc.i4 0x0C
    stloc.0
    ldc.i4 0x0A
    stloc.1
    ldarg.0
    ldloc.0
    ldloc.1
    and
    stind.i4
    ldarg.1
    ldloc.0
    ldloc.1
    or
    stind.i4
    ldarg.2
    ldloc.0
    ldloc.1
    xor
    stind.i4
    ldarg.3
    ldloc.0
    not
    ldc.i4 0x0F
    and
    stind.i4
    ret
  }
}
