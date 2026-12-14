.class public auto ansi sealed Strings extends [System.Runtime]System.Object
{
  .method public hidebysig static string Greeting() cil managed
  {
    .maxstack 1
    .locals init (string greeting)
    ldstr "Hello, \"world\"\n"
    stloc.0
    ldloc.0
    ret
  }
}
