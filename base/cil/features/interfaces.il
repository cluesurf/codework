.class interface public abstract auto ansi Greeter
{
  .method public hidebysig newslot abstract virtual instance string Greet(string name) cil managed {}
}

.class public auto ansi FriendlyGreeter extends [System.Runtime]System.Object implements Greeter
{
  .method public hidebysig newslot virtual final instance string Greet(string name) cil managed
  {
    .maxstack 3
    ldstr "Hello, "
    ldarg.1
    ldstr "!"
    call string [System.Runtime]System.String::Concat(string, string, string)
    ret
  }
}
