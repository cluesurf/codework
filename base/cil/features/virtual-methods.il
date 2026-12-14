.class public auto ansi Animal extends [System.Runtime]System.Object
{
  .method public hidebysig newslot virtual instance string Sound() cil managed
  {
    .maxstack 1
    ldstr "..."
    ret
  }
}

.class public auto ansi Dog extends Animal
{
  .method public hidebysig virtual instance string Sound() cil managed
  {
    .maxstack 1
    ldstr "woof"
    ret
  }
}

.class public auto ansi Cat extends Animal
{
  .method public hidebysig virtual instance string Sound() cil managed
  {
    .maxstack 1
    ldstr "meow"
    ret
  }
}
