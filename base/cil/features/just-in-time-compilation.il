.class public auto ansi sealed JitHotLoop extends [System.Runtime]System.Object
{
  .method public hidebysig static int64 SumStep(int32 n) cil managed
  {
    .maxstack 3
    .locals init (int64 sum, int32 i)
    ldc.i4.0
    conv.i8
    stloc.0
    ldc.i4.1
    stloc.1
    br.s COND
  LOOP:
    ldloc.0
    ldloc.1
    conv.i8
    add
    stloc.0
    ldloc.1
    ldc.i4.1
    add
    stloc.1
  COND:
    ldloc.1
    ldarg.0
    ble.s LOOP
    ldloc.0
    ret
  }
}
