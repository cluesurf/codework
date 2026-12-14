.class public auto ansi Rectangle extends [System.Runtime]System.Object
{
  .field public int32 width
  .field public int32 height
  .field public int32 area

  .method public hidebysig specialname rtspecialname instance void .ctor(int32 width, int32 height) cil managed
  {
    .maxstack 3
    ldarg.0
    call instance void [System.Runtime]System.Object::.ctor()
    ldarg.1
    ldc.i4.0
    ble.s INVALID
    ldarg.2
    ldc.i4.0
    ble.s INVALID
    ldarg.0
    ldarg.1
    stfld int32 Rectangle::width
    ldarg.0
    ldarg.2
    stfld int32 Rectangle::height
    ldarg.0
    ldarg.1
    ldarg.2
    mul
    stfld int32 Rectangle::area
    ret
  INVALID:
    ldstr "dimensions must be positive"
    newobj instance void [System.Runtime]System.ArgumentOutOfRangeException::.ctor(string)
    throw
  }
}
