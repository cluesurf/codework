module TypeErasure

type box (a : Type0) =
  | Box : value:a -> box a

let unbox (#a : Type0) (b : box a) : a =
  match b with
  | Box v -> v

// Type parameters `#a:Type0` are enforced at compile time and erased during
// extraction, so `int_box` and `str_box` share one uniform runtime `Box` layout.
let int_box : box int = Box #int 1
let str_box : box string = Box #string "a"

let verify_boxes () : Lemma (unbox int_box == 1 /\ unbox str_box == "a") = ()
