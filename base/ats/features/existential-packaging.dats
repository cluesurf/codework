#include "share/atspre_staload.hats"

datatype text_node = TextNode of (string)
datatype number_node = NumberNode of (int)

typedef render_ops (a: type) = @{ render= a -> string }
typedef any_renderable = [a:type] @(render_ops (a), a)

val text_ops: render_ops (text_node) = @{
  render= lam (item) => let val TextNode (text) = item in text end
}

val number_ops: render_ops (number_node) = @{
  render= lam (item) => let val NumberNode (num) = item in strptr2string (g0int2string (num)) end
}

fun render_all (items: List0 (any_renderable)): List0 (string) =
  case+ items of
  | list_nil () => list_nil ()
  | list_cons (entry, rest) => let
      val [a:type] @(ops, node) = entry
    in
      list_cons (ops.render (node), render_all (rest))
    end

implement main0 () = let
  val first: any_renderable = @(text_ops, TextNode ("hi"))
  val second: any_renderable = @(number_ops, NumberNode (9))
  val rendered = render_all ($list{any_renderable} (first, second))
  val () = case+ rendered of
    | list_cons (a, list_cons (b, list_nil ())) => assertloc (a = "hi" && b = "9")
    | _ => assertloc (false)
in
  println! ("rendered 2 existential nodes")
end
