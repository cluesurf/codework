module ContextualParameters

open FStar.Tactics.Typeclasses

class serializer (a : Type) = {
  serialize : a -> string;
}

instance serializer_int : serializer int = {
  serialize = string_of_int;
}

instance serializer_string : serializer string = {
  serialize = (fun s -> "\"" ^ s ^ "\"");
}

let encode (#a : Type) {| serializer a |} (value : a) : string =
  serialize value

let encoded_number : string = encode 42
let encoded_text : string = encode "ok"
