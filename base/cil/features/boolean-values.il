.class public auto ansi sealed BoolDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static void EvalFlags(bool& canRun, bool& blocked) cil managed
  {
    .maxstack 3
    .locals init (bool isReady, bool hasError)
    ldc.i4.1
    stloc.0
    ldc.i4.0
    stloc.1
    ldarg.0
    ldloc.0
    ldloc.1
    ldc.i4.0
    ceq
    and
    stind.i1
    ldarg.1
    ldloc.0
    ldc.i4.0
    ceq
    ldloc.1
    or
    stind.i1
    ret
  }
}
