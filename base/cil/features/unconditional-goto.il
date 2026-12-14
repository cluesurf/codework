.class public auto ansi sealed FlowDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 Process(bool ok1, bool ok2) cil managed
  {
    .maxstack 1
    .locals init (int32 status)
    ldc.i4.0
    stloc.0
    ldarg.0
    brfalse.s cleanup
    ldarg.1
    brfalse.s cleanup
    ldc.i4.1
    stloc.0
    br.s cleanup
  cleanup:
    ldloc.0
    ret
  }
}
