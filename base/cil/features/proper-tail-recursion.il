.class public auto ansi sealed TailRec extends [System.Runtime]System.Object
{
  .method public hidebysig static int64 SumTo(int64 n, int64 acc) cil managed
  {
    .maxstack 3
    ldarg.0
    ldc.i4.0
    conv.i8
    bgt.s RECUR
    ldarg.1
    ret
  RECUR:
    ldarg.0
    ldc.i4.1
    conv.i8
    sub
    ldarg.1
    ldarg.0
    add
    tail.
    call int64 TailRec::SumTo(int64, int64)
    ret
  }
}
