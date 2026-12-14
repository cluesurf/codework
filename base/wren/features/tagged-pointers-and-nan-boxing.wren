// Wren's VM NaN-boxes every Value into a single 64-bit IEEE-754 word:
// numbers sit unboxed; objects, null, and bools use quiet-NaN tag bits.
var values = [42, 3.5, true, null, "wren"]
for (value in values) {
  var kind = value is Num ? "unboxed-num" : "tagged-%(value.type.name)"
  System.print("%(value) => %(kind)")
}
