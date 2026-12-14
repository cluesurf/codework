.assembly extern System.Runtime {}
.assembly extern System.Console {}
.assembly HelloAot {}

// Compiled via ilasm + NativeAOT (ilc) into a standalone native executable
.class public auto ansi sealed Entry extends [System.Runtime]System.Object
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
