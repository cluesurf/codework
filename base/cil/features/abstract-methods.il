.class public abstract auto ansi Shape extends [System.Runtime]System.Object
{
  .method public hidebysig newslot abstract virtual instance float64 Area() cil managed {}

  .method public hidebysig instance string Summary() cil managed
  {
    .maxstack 2
    ldstr "area="
    ldarg.0
    callvirt instance float64 Shape::Area()
    box [System.Runtime]System.Double
    call string [System.Runtime]System.String::Concat(object, object)
    ret
  }
}

.class public auto ansi Rectangle extends Shape
{
  .field public float64 w
  .field public float64 h
  .method public hidebysig virtual instance float64 Area() cil managed
  {
    .maxstack 2
    ldarg.0
    ldfld float64 Rectangle::w
    ldarg.0
    ldfld float64 Rectangle::h
    mul
    ret
  }
}
