.class public auto ansi sealed MathOps extends [System.Runtime]System.Object
{
  // Returns twice the given 32-bit integer
  .method public hidebysig static int32 DoubleValue(int32 n) cil managed
  {
    .maxstack 2
    ldarg.0
    ldc.i4.2
    mul // multiply n by 2
    ret // return 2 * n to caller
  }
}
