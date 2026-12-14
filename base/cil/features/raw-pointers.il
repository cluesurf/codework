.class public auto ansi sealed RawPtr extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 MutateViaPointer() cil managed
  {
    .maxstack 2
    .locals init (int32 count, int32* ptr)
    ldc.i4.s 10
    stloc.0
    ldloca.s count
    conv.u
    stloc.1
    ldloc.1
    ldc.i4.s 25
    stind.i4
    ldloc.0
    ret
  }
}
