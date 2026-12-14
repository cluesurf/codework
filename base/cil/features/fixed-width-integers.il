.class public auto ansi sealed FixedWidths extends [System.Runtime]System.Object
{
  .method public hidebysig static void InspectSizes(int32& s8, int32& u16, int32& s64) cil managed
  {
    .maxstack 2
    .locals init (int8 small, uint16 port, int64 counter)
    ldc.i4.s 127
    stloc.0
    ldc.i4 65535
    stloc.1
    ldc.i8 1000000000000
    stloc.2
    ldarg.0
    sizeof int8
    stind.i4
    ldarg.1
    sizeof uint16
    stind.i4
    ldarg.2
    sizeof int64
    stind.i4
    ret
  }
}
