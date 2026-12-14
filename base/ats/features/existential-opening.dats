#include "share/atspre_staload.hats"

datatype circle = Circle of (int)
datatype square = Square of (int)

typedef shape_ops (a: type) = @{ name= a -> string, area= a -> int }
typedef any_shape = [a:type] @(shape_ops (a), a)

val circle_ops: shape_ops (circle) = @{
  name= lam (_) => "Circle",
  area= lam (item) => let
    val Circle (radius) = item
  in
    g0float2int_double_int (3.14159265 * g0int2float_int_double (radius * radius))
  end
}

val square_ops: shape_ops (square) = @{
  name= lam (_) => "Square",
  area= lam (item) => let
    val Square (side) = item
  in
    side * side
  end
}

fun inspect_shape {a:type} (ops: shape_ops (a), shape: a): string = let
  val prefix = strptr2string (string0_append (ops.name (shape), " area="))
in
  strptr2string (string0_append (prefix, strptr2string (g0int2string (ops.area (shape)))))
end

fun open_and_inspect (packed: any_shape): string = let
  val [a:type] @(ops, shape) = packed
in
  inspect_shape {a} (ops, shape)
end

implement main0 () = let
  val circle_any: any_shape = @(circle_ops, Circle (3))
  val square_any: any_shape = @(square_ops, Square (4))
  val first = open_and_inspect (circle_any)
  val second = open_and_inspect (square_any)
  val () = assertloc (first = "Circle area=28")
  val () = assertloc (second = "Square area=16")
in
  println! (first, " | ", second)
end
