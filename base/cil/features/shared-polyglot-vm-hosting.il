.assembly extern System.Runtime {}
.assembly extern System.Collections {}

.class public auto ansi sealed PolyglotClr extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 UseBclList() cil managed
  {
    .maxstack 2
    .locals init (class [System.Collections]System.Collections.Generic.List`1<string> items)
    newobj instance void class [System.Collections]System.Collections.Generic.List`1<string>::.ctor()
    stloc.0
    ldloc.0
    ldstr "alpha"
    callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
    ldloc.0
    ldstr "beta"
    callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
    ldloc.0
    callvirt instance int32 class [System.Collections]System.Collections.Generic.List`1<string>::get_Count()
    ret
  }
}
