.class public auto ansi sealed RadixDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static bool EqualFortyTwo() cil managed
  {
    .maxstack 3
    .locals init (int32 decVal, int32 octVal, int32 hexVal)
    ldc.i4 42
    stloc.0
    ldc.i4 052
    stloc.1
    ldc.i4 0x2A
    stloc.2
    ldloc.0
    ldloc.1
    ceq
    ldloc.1
    ldloc.2
    ceq
    and
    ret
  }
}
