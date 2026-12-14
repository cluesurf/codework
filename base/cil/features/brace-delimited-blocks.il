.class public auto ansi sealed MathOps extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 Clamp(int32 'value', int32 low, int32 high) cil managed
  {
    .maxstack 2
    ldarg.0
    ldarg.1
    bge.s CHECK_HIGH
    ldarg.1
    ret
  CHECK_HIGH:
    ldarg.0
    ldarg.2
    ble.s IN_RANGE
    ldarg.2
    ret
  IN_RANGE:
    ldarg.0
    ret
  }
}
