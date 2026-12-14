.class public auto ansi sealed PtrMath extends [System.Runtime]System.Object
{
  .method public hidebysig static void OffsetRead(int32* ptr, int32& third, int32& diff) cil managed
  {
    .maxstack 3
    ldarg.1
    ldarg.0
    ldc.i4.2
    sizeof int32
    mul
    add
    ldind.i4
    stind.i4
    ldarg.2
    ldarg.0
    ldc.i4.3
    sizeof int32
    mul
    add
    ldarg.0
    sub
    sizeof int32
    div
    conv.i4
    stind.i4
    ret
  }
}
