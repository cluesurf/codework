.class public auto ansi sealed Collections extends [System.Runtime]System.Object
{
  .method public hidebysig static !!T FirstOrDefault<T>(!!T[] items, !!T fallback) cil managed
  {
    .maxstack 2
    ldarg.0
    ldlen
    brfalse.s EMPTY
    ldarg.0
    ldc.i4.0
    ldelem !!T
    ret
  EMPTY:
    ldarg.1
    ret
  }
}
