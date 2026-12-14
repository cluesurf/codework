.class public auto ansi sealed DispatchDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 JumpByTarget(int32 mode) cil managed
  {
    .maxstack 2
    .locals init (int32 target)
    ldarg.0
    ldc.i4.1
    sub
    stloc.0
    ldloc.0
    switch (L200, L300)
    ldc.i4.0
    ret
  L200:
    ldc.i4 200
    ret
  L300:
    ldc.i4 300
    ret
  }
}
