.class public auto ansi sealed StackSpanDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 SumSlice(valuetype [System.Runtime]System.ReadOnlySpan`1<int32> slice) cil managed
  {
    .maxstack 3
    .locals init (int32 sum, int32 i)
    ldc.i4.0
    stloc.0
    ldc.i4.0
    stloc.1
    br.s COND
  LOOP:
    ldloc.0
    ldarga.s slice
    ldloc.1
    call instance int32& valuetype [System.Runtime]System.ReadOnlySpan`1<int32>::get_Item(int32)
    ldind.i4
    add
    stloc.0
    ldloc.1
    ldc.i4.1
    add
    stloc.1
  COND:
    ldloc.1
    ldarga.s slice
    call instance int32 valuetype [System.Runtime]System.ReadOnlySpan`1<int32>::get_Length()
    blt.s LOOP
    ldloc.0
    ret
  }
}
