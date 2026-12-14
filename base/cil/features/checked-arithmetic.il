.class public auto ansi sealed CheckedAdd extends [System.Runtime]System.Object
{
  .method public hidebysig static uint8 AddByteChecked(uint8 a, uint8 b) cil managed
  {
    .maxstack 2
    ldarg.0
    ldarg.1
    add.ovf.un
    conv.ovf.u1.un
    ret
  }
}
