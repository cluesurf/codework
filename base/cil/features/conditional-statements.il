.class public auto ansi sealed SignLog extends [System.Runtime]System.Object
{
  .method public hidebysig static void RecordSign(int32 n, class [System.Collections]System.Collections.Generic.List`1<string> log) cil managed
  {
    .maxstack 2
    ldarg.0
    ldc.i4.0
    ble.s CHECK_ZERO
    ldarg.1
    ldstr "pos"
    callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
    ret
  CHECK_ZERO:
    ldarg.0
    brtrue.s NEG
    ldarg.1
    ldstr "zero"
    callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
    ret
  NEG:
    ldarg.1
    ldstr "neg"
    callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
    ret
  }
}
