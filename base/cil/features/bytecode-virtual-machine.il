.assembly extern System.Runtime {}
.assembly extern System.Console {}
.assembly HelloVm {}

.class public auto ansi sealed Program extends [System.Runtime]System.Object
{
  .method public hidebysig static void Main() cil managed
  {
    .entrypoint
    .maxstack 1
    ldstr "Hello, Ada!"
    call void [System.Console]System.Console::WriteLine(string)
    ret
  }
}
