.class public sequential ansi sealed PointStruct extends [System.Runtime]System.ValueType
{
  .field public int32 x
}

.class public auto ansi PointClass extends [System.Runtime]System.Object
{
  .field public int32 x
}

.class public auto ansi sealed ValueVsRef extends [System.Runtime]System.Object
{
  .method public hidebysig static void Demo(int32& structOut, int32& classOut) cil managed
  {
    .maxstack 2
    .locals init (valuetype PointStruct sOrig, valuetype PointStruct sCopy, class PointClass cOrig, class PointClass cCopy)
    ldloca.s sOrig
    ldc.i4.1
    stfld int32 PointStruct::x
    ldloc.0
    stloc.1
    ldloca.s sCopy
    ldc.i4.s 99
    stfld int32 PointStruct::x
    newobj instance void PointClass::.ctor()
    stloc.2
    ldloc.2
    ldc.i4.1
    stfld int32 PointClass::x
    ldloc.2
    stloc.3
    ldloc.3
    ldc.i4.s 99
    stfld int32 PointClass::x
    ldarg.0
    ldloc.0
    ldfld int32 PointStruct::x
    stind.i4
    ldarg.1
    ldloc.2
    ldfld int32 PointClass::x
    stind.i4
    ret
  }
}
