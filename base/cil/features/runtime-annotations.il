.class public auto ansi RouteAttribute extends [System.Runtime]System.Attribute
{
  .field public string path
  .method public hidebysig specialname rtspecialname instance void .ctor(string path) cil managed
  {
    .maxstack 2
    ldarg.0
    call instance void [System.Runtime]System.Attribute::.ctor()
    ldarg.0
    ldarg.1
    stfld string RouteAttribute::path
    ret
  }
}

.class public auto ansi Api extends [System.Runtime]System.Object
{
  .method public hidebysig static string HealthCheck() cil managed
  {
    .custom instance void RouteAttribute::.ctor(string) = ( 01 00 07 2F 68 65 61 6C 74 68 00 00 )
    .maxstack 1
    ldstr "ok"
    ret
  }
}
