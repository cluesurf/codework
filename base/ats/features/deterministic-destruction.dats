#include "share/atspre_staload.hats"

datavtype scope_guard = ScopeGuard of (string, ref (List0 (string)))

fun append_end (items: List0 (string), entry: string): List0 (string) =
  case+ items of
  | list_nil () => list_cons (entry, list_nil ())
  | list_cons (head, tail) => list_cons (head, append_end (tail, entry))

fun drop_guard (guard: scope_guard): void = let
  val ~ScopeGuard (name, log) = guard
  val label = strptr2string (string0_append ("drop:", name))
in
  !log := append_end (!log, label)
end

implement main0 () = let
  val log = ref<List0 (string)> (list_nil ())
  val outer = ScopeGuard ("outer", log)
  val () = let
    val inner = ScopeGuard ("inner", log)
  in
    drop_guard (inner)
  end
  val () = drop_guard (outer)
  val () = case+ !log of
    | list_cons (first, list_cons (second, list_nil ())) =>
        assertloc (first = "drop:inner" && second = "drop:outer")
    | _ => assertloc (false)
in
  println! ("drop:inner, drop:outer")
end
