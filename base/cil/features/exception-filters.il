.class public auto ansi HttpError extends [System.Runtime]System.Exception
{
  .field public int32 code
  .method public hidebysig specialname rtspecialname instance void .ctor(int32 code) cil managed
  {
    .maxstack 2
    ldarg.0
    call instance void [System.Runtime]System.Exception::.ctor()
    ldarg.0
    ldarg.1
    stfld int32 HttpError::code
    ret
  }
}

.class public auto ansi sealed FilterDemo extends [System.Runtime]System.Object
{
  .method public hidebysig static string HandleHttpStatus(int32 code) cil managed
  {
    .maxstack 2
    .locals init (string result, class HttpError err)
    .try
    {
      ldarg.0
      newobj instance void HttpError::.ctor(int32)
      throw
    }
    filter
    {
      isinst HttpError
      dup
      stloc.1
      brfalse.s NO_MATCH
      ldloc.1
      ldfld int32 HttpError::code
      ldc.i4 404
      ceq
      br.s END_F
    NO_MATCH:
      ldc.i4.0
    END_F:
      endfilter
    }
    {
      pop
      ldstr "not found"
      stloc.0
      leave.s DONE
    }
  DONE:
    ldloc.0
    ret
  }
}
