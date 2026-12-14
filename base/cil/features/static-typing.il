.class public auto ansi sealed Pricing extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 LineTotal(int32 unitPrice, int32 quantity) cil managed
  {
    .maxstack 2
    ldarg.0
    ldarg.1
    mul
    ret
  }

  .method public hidebysig static int32 Demo() cil managed
  {
    .maxstack 2
    ldc.i4.s 15
    ldc.i4.3
    call int32 Pricing::LineTotal(int32, int32)
    ret
  }
}
