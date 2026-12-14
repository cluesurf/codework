module TypeClasses

open FStar.Tactics.Typeclasses

class printable (a : Type) = {
  render : a -> string;
}

instance printable_int : printable int = {
  render = string_of_int;
}

instance printable_bool : printable bool = {
  render = string_of_bool;
}

let format_pair (#a #b : Type) {| printable a |} {| printable b |} (x : a) (y : b) : string =
  render x ^ ", " ^ render y

let formatted : string = format_pair 7 true
