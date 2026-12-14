.class public auto ansi sealed TypeFilter extends [System.Runtime]System.Object
{
  .method public hidebysig static class [System.Collections]System.Collections.Generic.List`1<!!T> FilterByType<T>(object[] items) cil managed
  {
    .maxstack 3
    .locals init (class [System.Collections]System.Collections.Generic.List`1<!!T> result, int32 i, object boxed)
    newobj instance void class [System.Collections]System.Collections.Generic.List`1<!!T>::.ctor()
    stloc.0
    ldc.i4.0
    stloc.1
    br.s COND
  LOOP:
    ldarg.0
    ldloc.1
    ldelem.ref
    isinst !!T
    dup
    stloc.2
    brfalse.s NEXT
    ldloc.0
    ldloc.2
    unbox.any !!T
    callvirt instance void class [System.Collections]System.Collections.Generic.List`1<!!T>::Add(!0)
  NEXT:
    ldloc.1
    ldc.i4.1
    add
    stloc.1
  COND:
    ldloc.1
    ldarg.0
    ldlen
    conv.i4
    blt.s LOOP
    ldloc.0
    ret
  }
}
