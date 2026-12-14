.class public auto ansi sealed Parser extends [System.Runtime]System.Object
{
  .method public hidebysig static int32 ParsePositive(string text) cil managed
  {
    .maxstack 2
    .locals init (int32 n)
    ldarg.0
    call int32 [System.Runtime]System.Int32::Parse(string)
    dup
    stloc.0
    ldc.i4.0
    bgt.s OK
    ldstr "non-positive"
    newobj instance void [System.Runtime]System.ArgumentException::.ctor(string)
    throw
  OK:
    ldloc.0
    ret
  }

  .method public hidebysig static int32 SafeParse(string text) cil managed
  {
    .maxstack 1
    .locals init (int32 result)
    .try
    {
      ldarg.0
      call int32 Parser::ParsePositive(string)
      stloc.0
      leave.s DONE
    }
    catch [System.Runtime]System.Exception
    {
      pop
      ldc.i4.0
      stloc.0
      leave.s DONE
    }
  DONE:
    ldloc.0
    ret
  }
}
