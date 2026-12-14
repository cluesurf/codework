.class public auto ansi sealed FloatOps extends [System.Runtime]System.Object
{
  .method public hidebysig static float64 CircleArea(float64 radius) cil managed
  {
    .maxstack 2
    ldc.r8 3.141592653589793
    ldarg.0
    mul
    ldarg.0
    mul
    ret
  }

  .method public hidebysig static bool CheckSpecials() cil managed
  {
    .maxstack 2
    .locals init (float64 inf, float64 nan)
    ldc.r8 1.0
    ldc.r8 0.0
    div
    stloc.0
    ldc.r8 0.0
    ldc.r8 0.0
    div
    stloc.1
    ldloc.1
    ldloc.1
    ceq
    ldc.i4.0
    ceq
    ret
  }
}
