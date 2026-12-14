.class public auto ansi sealed Search extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 FirstEven(int32[] nums) cil managed
  {
    .maxstack 3
    .locals init (int32 i, int32 cur)
    ldc.i4.0
    stloc.0
    br.s COND
  LOOP:
    ldarg.0
    ldloc.0
    ldelem.i4
    dup
    stloc.1
    ldc.i4.1
    and
    brtrue.s NEXT
    ldloc.1
    ret
  NEXT:
    ldloc.0
    ldc.i4.1
    add
    stloc.0
  COND:
    ldloc.0
    ldarg.0
    ldlen
    conv.i4
    blt.s LOOP
    ldc.i4.m1
    ret
  }
}
