.class public auto ansi sealed CleanupDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static void RunWithCleanup(bool shouldFail, class [System.Collections]System.Collections.Generic.List`1<string> log) cil managed
  {
    .maxstack 2
    .try
    {
      ldarg.1
      ldstr "open"
      callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
      ldarg.0
      brfalse.s OK
      newobj instance void [System.Runtime]System.InvalidOperationException::.ctor()
      throw
    OK:
      leave.s DONE
    }
    finally
    {
      ldarg.1
      ldstr "closed"
      callvirt instance void class [System.Collections]System.Collections.Generic.List`1<string>::Add(!0)
      endfinally
    }
  DONE:
    ret
  }
}
