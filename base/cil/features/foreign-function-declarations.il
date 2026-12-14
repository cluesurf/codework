.class public auto ansi sealed NativeLibC extends [System.Runtime]System.Object
{
  .method public hidebysig static pinvokeimpl("libc" cdecl) int32 abs(int32 'value') cil managed preservesig {}

  .method public hidebysig static int32 AbsSum() cil managed
  {
    .maxstack 2
    ldc.i4.s -42
    call int32 NativeLibC::abs(int32)
    ldc.i4.s 17
    call int32 NativeLibC::abs(int32)
    add
    ret
  }
}
